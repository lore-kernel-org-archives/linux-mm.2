Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EB1D606A6AA
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bt5uFPCN
Received: by kanga.kvack.org (Postfix)
	id 14B666B095F; Thu, 10 Dec 2026 15:37:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FBF86B0961; Thu, 10 Dec 2026 15:37:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDE8F6B0962; Thu, 10 Dec 2026 15:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B6CBB6B095F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:37:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2D54D160811
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:37:13 +0000 (UTC)
X-FDA: 85529233146.02.419E3CF
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3186180017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=bt5uFPCN;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935031;
	b=1mQg1WWTxQV7XUU/vwTStecPA5urn5vs2uIf7GXpbySgpPziXXzllLaN6SIHW/8StYmOza
	ozBEvb5ODlVhBZwBpU8fB0LcQWLQwUYPuRhGcxKkdBLGHVPeP1xVCPk24CvTCqREfs0pbh
	OKuuPj5yk+PAnHWIIyqdHC+trHkTKMA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
	b=UIXHtakEk84w7G1SU3L+BYjhzFEkZYdvLHtZ9kHbx6zD86LjIHfJ0HMexG/d19yRPZMa1z
	wMgbIcfp9OvJc54xv85JgiW8I2G9GNfiScp98lMFa/IFtXN5f6YzgYuWBZGEMCTtP2fObt
	gxV/FZ+0jR0SO8zDusyysqRT3zDCCfk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=bt5uFPCN;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b2d14968c9so2051437b3.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935030; x=1797539830; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=bt5uFPCNut5C9ouSHLPFoht4FLKF2eRmNHR3B+1i81tIUDjMdi152HTCvRJYVlePoJ
         xO9LrVoIpIp9H6uLjC8I+SC1y4B8/HMh93Z4ICM/r007RZYiPIrOT2cIi97fZRiIzZgo
         wn+9yxQPLzRMG6bdIHW0QalA6Y/sjGdNJ9peI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935030; x=1797539830;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=DymuMHwosFKLiPN8S9ZUr4gm5Fr4fiIPV1Gra5AuVWq2Iu/rvGk7SFb8jplKR4Qxuu
         z81X0ZKQJ7qjNAFU51l8Np0ZQf645UhZndKXQI2VxS6OV1alZasbGUOLueDrPn7aWjqJ
         ZVt3WFD5uRoqF53VICbxfiZvaBBHHtvhxFproMyfeSjJi+9r5tbLdNKzTOErRXxaSJJf
         Jh8d9FM1PK4MI6d5SMThSwvOGgQM1M8VKIHn5rVFdRgAoaCgeNh+6h9Vj8jI1nvNF0So
         yR38eVqg6yvXq5u4kpJnn4LXcxsBOTGx4IlFeMvXdMPYFtruDqBD48zzdz1/gRb0GASe
         kacw==
X-Forwarded-Encrypted: i=1; AL+hErE790oIZy9Ot4GwVcnGH6CSkq3XELkX/J591bNn6EOZcnaFbfjiCrBX2KkSj1ICNSFwqKilxJROUA==@kvack.org
X-Gm-Message-State: APuU4Z8KMm4Nc8hx4dRJJMGUAHRDIm3eTysrvD/2BkqxyrOnevZ3Sk1+
	yOu6y1Eq/5tD6bxoA/+A/PZOUllgdqvz4u6OzoC1gWWqvJ9FpW3J7ex9NZw28i+W7Uk=
X-Gm-Gg: AZFdTZepkEjmFbgf7JX2zPA+zPLHORtV2paO2XHuujqZL+FN8jWnX5Gpd0Aq/sKIQ3T
	LgALoYCSr70Q3Enbg6fkJFhB7JiIqBtLZa2ea++7kdW53xRb96HLHj7iS92cNiwFxzz3Q3skugq
	JscURJkoUFRzqF1ZAebfBXWHVJnZPWQTihrEEVvkuqVqQFSmHosE08YOJWdFfnwvUjDFG6GrpT0
	zWjqzrpLy+LH+m6OhI2iS1+x8hbh0viNi8tG2tdqDoqtNdQKrdsVCYan6yw9bEfi0j7sPRjPzU4
	nKu6rxRT6x3Lrp3Mx/Eb06Yw0B6HNlf4M8ANA4Gq2Pto8BU5fIbl1WuyDyE6JiW1xZDFJptaVIf
	sIp2HF21x5BlupQOdkdLZO7oXfBrC212FmI8P3OqZujg2kEwl0r4skKrmO0pDt38AlW5358qFhf
	mMZpwaR6zB7QsbJo6g4rcUYisI3rI7RN3UrFPkuu4uyBFhnGI9Aovar2EE3lRKZc5wpWkiSEs3r
	kMScQ+EhRtnMK/37kOdGWWHriz6VzJUSMy0naLZkVAb5BTDg1Kcox9P1ljEdiYRO2EM+reBe5BS
	/WlwKUDnw6z8oKABBJkw4TtQTK8dvWA8FqLdOb7mmZCLIiHnfKorVw4i5+kz+2LZsYSTVR2m07H
	iTyq4/IivXoMG3o+sO9YMMl6CMfxbSgLFA13VHOuGVOB2t5ktQMZvIbWEbfNUUcpys127YH/qT/
	/uUYi7tVmyrLyi2+aObPefbCT/5CdhTcoS3UEZ+3/0DbW89+Lo34DU+IHhdt8xZRYqATe6Sg6sU
	JroqiUM8Ftuku6xk5w=
X-Received: by 2002:a05:690c:e154:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b75eb16cacmr730227b3.57.1796935029914;
        Thu, 10 Dec 2026 12:37:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm948337b3.29.2026.12.10.12.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 15:37:07 -0500
Message-ID: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kho: docs: note that early allocations use memory without
 preservations
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Alexander Graf <graf@amazon.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: pqo578rx5xg387ekcn35hy6zo86ig153
X-Rspamd-Queue-Id: 3186180017
X-HE-Tag: 1796935030-673760
X-HE-Meta: U2FsdGVkX1+siJ0JPmzRqc5aBUmDuiHlSePDS4fJiqShWR/WWzZPgu7iodt4iVvajncVa87dr/FX/YO+27ud53MsCtrLGwIMHH8iZYByfjOSltfS1BLTX/utD1lGj2x3TUUvnZzAkz8BXA36kYZmYMIr5f1N1xIIYDml6fFl8tMJz/Z38sOKXyCI2dEUOnAEizEixIkLRk+wv4AoKLGWETbi92QE+T/sVsCox/Woipohbe6Dl9vHRR0wt7TLyjkKtojYn0a6/yu3J8QqZBu+Rqhddz465Zh0Wjm6Ao2hqsLh+/75WC6DK7WYdlLn3RRDO+9Ja7lmdPLTZssY4Ib/q+4EQGhGntE/m/NOd2DT+BZdMKt6Uq0tcuLs+vrT6HGiPvFsUPZrq6H+dk7rwyiQ/L5Ho79nEb1GsG6gzmzs24uYMex2NRbjCuSaLs3B8H1f7VmPtFp0QQoLXeL/YGWfRjDm9i6IwqwumjgnxaspoAvrEUf+Bne8K85fmR/+QmzhQHDbsAIBlQCclmlQtwmphhBFDPQCQQprJM8bF3f4awij5QOUC1UJGVOcCDjuXlH2jOxEFWxiZDJvkieVkFCyNlR4jy4tHmTC3BH2DBLtuCsfOlbqX5h4ksbNJajDI9GpJuplvPJcdDBQnG1+1i7aulMHgzN/pVFeS43L+tuMSDgJU8U8BQcUA5MCojeOtTYFX8dcT+685d52kJXGguJzgsr0TCOWCX0ylA9NwmZvQEP4Ou3CDjIP5b5dfd6R7BDOoO00bU6f5sxzgb8UOxdMtDiujdK9wdei38eCOYTUKxcqH9hDAIz1VyBJMS/4FwGh4HPM5TBppqs/TWULQokztakm7iXgCdDZmeDcLmJLaUKRIXjQfTEVgiKfyf6SdVEOlYd4H6ESTZm30poNqCeserZXc9CCUPOHXSkjtRd7TXJPGrJICirZlxU6CSq4qGVXBnEWWIETJtML6G5cMra
 hD7Fp/Q1
 /OHm0T68QotSAvLX5JC7aMvuEc8hsk5Gpzb/QZiGRfso0H1rJRt2c52RPUust7fa7Rx6VnvW55t8GTK4U7wAM7uSvQ7jOQ2fHXGG9zastFXF1owsFY8Iq4HwFjCoHCCUZKWgJG+X65uqVpwxK8qAPoW87myhBLIzRpm/VjBEVIo4M2CN1ejvTbllbQweL4gM9pCGuATcJr6R8UnFlZ97Gt0HOYFP1Ua7V36hW6o0Nmx4ZBq1HG1u69hWskpo5llKFPX9buOE1Ws5iomeZw2pxrbbBnEvev/DaAlK+9FNTBfassXgaBVfqKq5NRegbYnqwv4OkNBKaNbbMBRptqtHZX6uxvT/5MyP3CuW9pTzeVO5rHBhLa2c0qdj55l8Se+antD+WTbn4EKbSdVVRCe1Ue2j3RiOwBlKRx2NUMZkw7ApRj1oXZOoQkQnpelWv6sbRfUzDij9M9xwG7LaJEn+8YWOdmU4kSm82ICMKrPOZ91LPjuh9O0XvRIt+kyrAKhlF005MaKHFELmgvy/lbMTC9yussyLFnXEIA13aFGfsuqzOUeTj82nEZAbfo5B5oJAQBFKU2h5xEjiOI8zE6PyMpGT2ukoMF6nEpnxrZMaJkhXfcIjKUdq6ePVA5IdjsmU3fwJrWAZO7d+YJlfOWapQWHI9gPc+CtXsVpCmywzsq+b00rthkv3V5rdtGx0rYciHGYA4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boot memory regions section says that after kexec the new kernel
only allocates from bootmem until the page allocator is up. That stopped
being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
kho_discover_noprsrv() has marked each 1 GiB block with no preserved
memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
well as from bootmem. HugeTLB pages that memblock allocates at boot are
kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation") they are not
counted when sizing it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on the liveupdate tree's next branch, since it needs
8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
liveupdate-7.5, which mainline doesn't have yet.

 Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
index b09547e10ba2..92860ed1bdd2 100644
--- a/Documentation/core-api/kho/index.rst
+++ b/Documentation/core-api/kho/index.rst
@@ -47,8 +47,8 @@ Boot Memory Regions
 
 To boot into kexec, we need to have a physically contiguous memory range that
 contains no handed over memory. Kexec then places the target kernel and initrd
-into that region. The new kernel exclusively uses this region for memory
-allocations before during boot up to the initialization of the page allocator.
+into that region. The new kernel uses this region for memory allocations
+during boot up to the initialization of the page allocator.
 
 We guarantee that we always have such regions through the boot memory regions:
 On first boot KHO allocates several physically contiguous memory regions. Since
@@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
 memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
 no global region when ``CONFIG_NUMA`` is disabled.
 
+The boot memory regions are not the only memory that early allocations can use
+after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
+block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
+From then on, memblock allocates from these blocks as well as from the boot
+memory regions. HugeTLB pages that memblock allocates during boot only come from
+these blocks and never from the boot memory regions, because they can be
+preserved. Allocations made from ``setup_arch()``, such as the area reserved for
+``cma=``, happen before this and can only use the boot memory regions.
+
 By default, the size of the boot memory regions is calculated based on the
-amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
-option may be used to explicitly define the size of the boot memory regions.
+amount of memory allocated during boot, not counting those HugeTLB pages. The
+``kho_bootmem`` kernel command line option may be used to explicitly define the
+size of the boot memory regions.
 
 The boot memory regions are declared as CMA when the page allocator is
 initialized so that their memory can be used during system lifetime. CMA gives

base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1


