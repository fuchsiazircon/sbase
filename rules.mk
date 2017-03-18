# Copyright 2017 The Fuchsia Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

THIRD_PARTY_SBASE_DIR := $(GET_LOCAL_DIR)

SBASE_NOT_WORKING := \
    chroot \
    getconf \
    time \
    uname \

SBASE_PROGRAMS := \
    basename \
    cal \
    cat \
    chgrp \
    chmod \
    chown \
    cksum \
    cmp \
    cols \
    comm \
    cp \
    cron \
    cut \
    date \
    dirname \
    du \
    echo \
    ed \
    env \
    expand \
    expr \
    false \
    find \
    flock \
    fold \
    grep \
    head \
    hostname \
    join \
    kill \
    link \
    ln \
    logger \
    logname \
    ls \
    md5sum \
    mkdir \
    mkfifo \
    mktemp \
    mv \
    nice \
    nl \
    nohup \
    od \
    paste \
    pathchk \
    printenv \
    printf \
    pwd \
    readlink \
    renice \
    rev \
    rm \
    rmdir \
    sed \
    seq \
    setsid \
    sha1sum \
    sha224sum \
    sha256sum \
    sha384sum \
    sha512-224sum \
    sha512-256sum \
    sha512sum \
    sleep \
    sort \
    split \
    sponge \
    strings \
    sync \
    tail \
    tar \
    tee \
    test \
    tftp \
    touch \
    tr \
    true \
    tsort \
    tty \
    unexpand \
    uniq \
    unlink \
    uudecode \
    uuencode \
    wc \
    which \
    whoami \
    xargs \
    xinstall \
    yes \


THIRD_PARTY_SBASE_CFLAGS := \
    -Wno-sign-compare \
    -Wno-missing-field-initializers \
    -Wno-discarded-qualifiers \
    -Wno-maybe-uninitialized \
    -Wno-strict-prototypes \
    -Wno-type-limits

define make-sbase-program
$(eval MODULE := $(THIRD_PARTY_SBASE_DIR)-$(1))\
$(eval MODULE_NAME := $(1))\
$(eval MODULE_TYPE := userapp)\
$(eval MODULE_SRCS += $(THIRD_PARTY_SBASE_DIR)/$(1).c)\
$(eval MODULE_STATIC_LIBS := uapp/sbase/libutil uapp/sbase/libutf)\
$(eval MODULE_LIBS := ulib/mxio ulib/c)\
$(eval MODULE_CFLAGS := $(THIRD_PARTY_SBASE_CFLAGS))\
$(eval include make/module.mk)
endef

$(foreach pgm,$(SBASE_PROGRAMS),$(call make-sbase-program,$(pgm)))
