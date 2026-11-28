Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18898606A326
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=P1zcC0r7
Received: by kanga.kvack.org (Postfix)
	id 1034A6B05B8; Sat, 28 Nov 2026 13:27:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 065116B05B9; Sat, 28 Nov 2026 13:27:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBCF16B05BA; Sat, 28 Nov 2026 13:27:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C20BA6B05B8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 50D0B40642
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:43 +0000 (UTC)
X-FDA: 85485361206.29.7A8DBBE
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6827C40008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:41 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=P1zcC0r7;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890461;
	b=Uw0aw59CcUbymWHkiDRvqyYPgzvXL3e/CvgQtAOvmuYOfnN1BECA9GF7EA8Qz0at/zktF6
	n4GaDLEAQEpDfFhziaKeTxzhPEJl2EIo7saSV+b4qSxb3lTQQ5hKH7MvVLBqClemE/1tqy
	78b3I9b+Uq7xpjuyjXC3RjiIV1D/pcg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qS7gE9joH/zv7OfYv0paV200SasrbkYDioRK8oKXElY=;
	b=7dMTNBGhqiGo2Vj6y3g7WD+88qj88T23hhiXLXEQjo+OOB+x5mW4WQzpMLies/ed0TvgVx
	ydpVBGfQpLd51Rh9o2SoNVgecjgIS8ZgK/kUzhLCb2ABWTgKQ9rtFegaCjEYPcsebiubbv
	DFHuHwvH3SUn+36x3R5D7jnif+itsI0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=P1zcC0r7;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0dba37a7fso73899727b3.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890460; x=1796495260; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qS7gE9joH/zv7OfYv0paV200SasrbkYDioRK8oKXElY=;
        b=P1zcC0r70fzVMbxyUuRdebG0KOz9GgbVbzptLB22nGhm7ZyTbki22jWUs6Jm1RQjCb
         0Onv68qVSp3UYQxo0vkLl6dNbsKK/7Olrir781ZGLeHiXDOen/aPidClzJDu8fYS2xFu
         xlv43AmVCRwCyST5cyRXzRF9EsNsOD94psQnU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890460; x=1796495260;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS7gE9joH/zv7OfYv0paV200SasrbkYDioRK8oKXElY=;
        b=WhJgDb/gsqZGiGCeado3B5NHon5N5X/E4HErA0p9VK6kA5zfDI0f4wvq/d5FZSZcdt
         7cRKnBSNnaRfVaUh/RMXkKGN5aegAzqfi1tm504T02krfF628e6bD0BA8GjkJTlvU4lD
         sEquIxD9x3V23UjAxG/uzkam4GGGGcEOESW9+OqsTh/zZXjLp7JaHeLmhvrUKHjD7Mo6
         U/6vQOcYigkkK7vct6fTyHCVSgGxX20k7M+OmjeINGwn+ZfWXNUQ+MI4iLzfPpLzUyOf
         Qr1GUJ68GoHBu+9+RvLRU2zmUpyV/VqBABKILENFSHcix8Ez3Drupq4vQinwE41KhKDu
         M9fQ==
X-Forwarded-Encrypted: i=1; AL+hErHMaocgFCJpue/wRACrcBg2+tmJs2Iqa5yjh2QzoWiXqRcPpB+nWcfwKmMq/HoE5tWp2FDbb4S/5Q==@kvack.org
X-Gm-Message-State: APuU4Z9H6FB8xU8E4Kh06bKrW5GTDbZe7b5KbGj3QleLPXL9gFQbhnrF
	+vYfJnzxw/ZyX2C8ZDlLuZA3bNz8G7bLsV/d1DCHBxFXNeZHT5qK6O4IiKBZsCmZKEw=
X-Gm-Gg: AZFdTZeaVYku4BgwTIXUWa6aZcl8m3ESycjvpG3TIj+lJ4kt4mxPqCzVk6mszC6stI3
	NBE+8jSEW/TlSa39OSjdgrjgryQljwYZTuGq/MhtMhn9/GEicOled+UAaXjvO6l51JjTRU5p7p1
	59Fi838JJBnDc+kescLl+GCu7sXrUjGzYusjcDq2S23RFsQA/4WMrl2F/7EjvzjIpNC+8aNW5vY
	U4jG3471jaCq8yMCeWaRYpbBUAh2513LwFQOJ0CyuxaUHcXuQcqmmerwllIoI1IHC40oXTUjRXk
	s2GG/wPQDRqnjm1aBHS2xTucHnrte2Q3gFuoLSh3b9fPsAKDVHtqAeuymvrA58AnLQCk2daXbIe
	7AAc9Zdv2P2+yef2zwhXqL2GerBsUDp5LccY0H8XIxCs25Aq0Rlrbk/+mu1y5H+05QzHC4QMEvl
	8M57kKv5vp24IsaYinfyRLQPt/qYc+CeKqB6Xs/RwwRRMLnMHkvK9Qrf3lan3q1PZKZ8Im8OYnq
	he0CaxefJc5y/SXErF87zDWWApK6LWkWm9ug+ACnNScp+GTbPwiwf4LNZhXSDinWkeTAvy2Dul+
	EyZW3RRweeU8bcgXojsxrL+TzccDyczPKdEk9tPGi1jSrcRFiygOmQhVt/YbB/IG37W32LRC/Ce
	RDEJf6ZuaIhcpT4uM/TU3s4rQeUbQQUHJ2FJa7Bg2eIgmkc3C1E1sprwnOrFx7cZPy1ZbtrkBvN
	Gj/ym3c3FRaiIwfQn8z2jh1I9s4HVmLB7Q1FOAXRCP6XRbsFxt5f0AHsSd2NiP30Y7Je2vFlzky
	ftqr0NKotKYFpoR7OdOu7U=
X-Received: by 2002:a05:690c:b14:b0:8b4:cb03:c8bd with SMTP id 00721157ae682-8b52051dca4mr104628727b3.68.1795890460589;
        Sat, 28 Nov 2026 10:27:40 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb0a2sm106224897b3.27.2026.11.28.10.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:40 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:38 -0800
Message-ID: <3131fae711e7e2350689ebf4dbf5cb8209625cf5.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/7] kho: Expose rejected handovers that look like cold
 boots
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 6827C40008
X-Stat-Signature: 35muctgb7rbm9qbj871epojyak7tmnpc
X-Rspam-User:
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795890461-244324
X-HE-Meta: U2FsdGVkX18Yet6SqJ0IzuhpNV1b0Tl/dmvrY9Yjv/g8p3Y/b8xYy1t7Kfr6xILnjaGmxcjEJIDfS3JlErvcl83z9uQ9WWn6FoXbYgFKIU9nupkd6kAf82Ry5Uoly3WgiwFV9purO0r1E+9dKV/wHFfqN1Mw8kWvpOQUuiqhavenJlAF/DLuLM2J0dnSH/r0bzNzVOJjSVnJlzboAb4rWo/qlepKsF+RPE5RwgfZP4i/F+HyQMUg48+68n8xUO4AleCzvGGQ31BSvxukJ4EKAe30GS0/Q5q+eD4lsTQ5gkfXVkGQzs5MgihiEyIvoo+k0cVHagt+qAuyKCzO/+2cSmob3Cpv6rCLWTdV7mFnd+HHrHj0CMEQk/EWPJ2t7jX5P2d4KieI9vTLSEmXTPmD4XG+zoVCJUtA0UcZ0zoWOTKlKKTiCocsw7nUDdVhIcdU+wV3siRGjGjbGO21Qlj4+S4AUu+6Oy6tp9Q2BdeIZBSQqggT3fXbxHfn7BFufNqMGZZBdS3T82U1jfoLP3/40R9YwbGZolICZfTQCiLYms2D6s2BTFLagoClBnqwhsZCeJDVYY6IiXH2lf5AE9+uoeK/d5eCYW74ujyNfEXKKNiA0HGjm7a0P1uYpTGDeKQof3mhPCwQhLiCoiH4Q0o0/E11uRCdO42nuXGFMuNdvdWnmGpywmRKdsgsM6k4GU+VFxX3bEz0uGZlTpuMqK7nZ5VQV+LT1F94nswDl5YcDgSw0dagJDjll4twevepPHpkqFOxPF1HBaYQzNvxT3ux4zjWbt3ezQWcogCyusDwOlOWkmWL4zmkijVxpp2MFG3CUugCu+vySJzhraY3qiX4m5c6ElApFzLZ9Lg2vvHJhTPos9SzuIbDS6i5NLNa1d5+ds9yZu8MoJe4ehRJ7QEJPE78FcaeSv60/lNaYFWjI6pTjB8TjPkGCcVZFH9vYZkX8c7u5CdxKKQ6pg5Y9g1
 Co/Km+o/
 xjOm9j5Ns0+1yztSAArQg/hUulWiSBi9zYeT1MYuEoHudNDeUJGVBcjTdpvTuMJxM0fpBmdA3vZiQMnpd8yWI/CknMV+DPVF5RyOYpNzH1871UtR9TxAgWub755aXfNsNYjVQQUHCIjOZa9ggYNhWsX4e7OU2+CJ4qYg0bIdClCnRju2wVVieS0+7lEOh0BxsfMXupMZkhpqt+2tKZ//ppxzSzdK4g0xNCyU4RaQ7//h1o1aZtuzNK2qNc4FnkAEMPMZLLjM+SLCsXyfZgYEqQ302+uuHVso/YJIXMDKJmrLYRXnIE+G9hNdXU8hsrTXQS7ikh6shJyYhSa7vY0WPqrM7+IiLZ/r4xY8uFhE1qkeyhAvsqMTPRfpMQ/ZoZTTEiAIkNsQgGDKPqLFYz+C/UJzkpEBV4BG6kmfQVI7A1z1Kld2OzVBPZ9YMBI0axM75UE6qPuwVNyW2dtA30dOkWq9kLP+k8udT2mlDp/avlEgdxNcJHDnYA1ntYYAucGpbCqscbQMc7IBL9JeDQ10VDqCJfHYVdzEct//5Frs7UdfrGkfUNlaj91VDp1d177JeXacvh0AtyVUvEhYTMAe9aL7kwYH9hU9eAyS3YsnBocU3SZWIJ18QXhjFn7Z92ANWoBDLvI8pQMrltBjvWChtvYFQF1ISufzt15WipdfbTZmAC13VQiptzxUObDsd4wAIL62vtyjrdWNUACIzgUsMzVqSc6W5s8vI3GjI98BSuygS919uNA7vK3enOa3HJ0DmP396tGnNH4oX0HSKgxERNkqhGmiC1hHGs1EG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Meta, our rollout needs to stop if the new kernel rejects the KHO
handover. For example, if it doesn't recognise the handover FDT's
compatible string, it can boot normally with all the preserved state
lost. LUO's incoming/state reads "none", as on a cold boot. We log
"disabling KHO revival", but our fleet collector reads procfs and sysfs
and can't rely on kernel logs from every host.

Let's add /sys/kernel/kho/incoming/state so the collector can tell a
rejected handover from an ordinary boot. "revived" means the kernel
accepted the handover and completed the preserved memory map walk. LUO
reports the outcome of restoring sessions separately.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. It is set up separately from kho_init(), because
kho_init() returns early when KHO is disabled, and a rejected handover
still needs to be reported then.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-class-misc-liveupdate   |  3 ++
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  2 +
 kernel/liveupdate/Makefile                    |  2 +-
 kernel/liveupdate/kexec_handover.c            |  9 ++++
 kernel/liveupdate/kexec_handover_internal.h   |  8 +++
 kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
 8 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
index 25e3b49d7aeb..8c3814ee3d37 100644
--- a/Documentation/ABI/testing/sysfs-class-misc-liveupdate
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		"deserialized"  The sessions can be retrieved.
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
+
+		See /sys/kernel/kho/incoming/state for the status of
+		the underlying KHO handover.
 Users:		system monitoring
 
 What:		/sys/class/misc/liveupdate/incoming/sessions
diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..21488e35d1f3
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Status of the incoming KHO handover:
+
+		"none"     No handover was passed to this kernel.
+		"revived"  The kernel accepted the handover and completed
+		           the walk of its preserved memory map.
+		"failed"   The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 4281da6be5fa..8810813a5d0a 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -81,6 +81,14 @@ At scale, correlating crashes to the previous kernel version enables
 faster root cause analysis when issues only occur in specific kernel
 transition scenarios.
 
+sysfs Interfaces
+================
+
+``/sys/kernel/kho/incoming/state``
+    Status of the incoming KHO handover.
+
+See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
+
 debugfs Interfaces
 ==================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 5c74e7dfcdc0..baf39fcc0e87 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14779,6 +14779,7 @@ L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	include/asm-generic/kexec_handover.h
@@ -14786,6 +14787,7 @@ F:	include/linux/kexec_handover.h
 F:	include/linux/kho/
 F:	include/linux/kho_block.h
 F:	kernel/liveupdate/kexec_handover*
+F:	kernel/liveupdate/kho_sysfs.c
 F:	lib/test_kho.c
 F:	tools/testing/selftests/kho/
 
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index d9f469462556..6de82ffe8d40 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -7,7 +7,7 @@ luo-y :=								\
 		luo_flb.o						\
 		luo_session.o
 
-obj-$(CONFIG_KEXEC_HANDOVER)		+= kexec_handover.o
+obj-$(CONFIG_KEXEC_HANDOVER)		+= kexec_handover.o kho_sysfs.o
 obj-$(CONFIG_KEXEC_HANDOVER_DEBUGFS)	+= kexec_handover_debugfs.o
 
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 233c126f6352..aff96aa401f8 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -102,6 +102,7 @@ struct kho_in {
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
+	enum kho_incoming_state state;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -1744,6 +1745,7 @@ err:
 	 */
 	kho_in.fdt_phys = 0;
 	kho_in.radix_tree.root = NULL;
+	kho_in.state = KHO_INCOMING_FAILED;
 }
 
 static __init int kho_out_fdt_setup(void)
@@ -1770,6 +1772,11 @@ static __init int kho_out_fdt_setup(void)
 	return err;
 }
 
+enum kho_incoming_state kho_in_state(void)
+{
+	return kho_in.state;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
@@ -1981,6 +1988,7 @@ err:
 	 */
 	kho_in.fdt_phys = 0;
 	kho_in.bootmem_phys = 0;
+	kho_in.state = KHO_INCOMING_FAILED;
 }
 
 void __init kho_memory_init(void)
@@ -2079,6 +2087,7 @@ unmap_bootmem:
 unmap_fdt:
 	early_memunmap(fdt, fdt_len);
 report:
+	kho_in.state = populated ? KHO_INCOMING_REVIVED : KHO_INCOMING_FAILED;
 	if (!populated)
 		pr_warn("disabling KHO revival\n");
 }
diff --git a/kernel/liveupdate/kexec_handover_internal.h b/kernel/liveupdate/kexec_handover_internal.h
index e9685e1ef6d7..b559f5d43116 100644
--- a/kernel/liveupdate/kexec_handover_internal.h
+++ b/kernel/liveupdate/kexec_handover_internal.h
@@ -22,6 +22,14 @@ struct kho_debugfs {};
 extern struct kho_bootmem *kho_bootmem;
 extern unsigned int kho_bootmem_cnt;
 
+enum kho_incoming_state {
+	KHO_INCOMING_NONE,
+	KHO_INCOMING_REVIVED,
+	KHO_INCOMING_FAILED,
+};
+
+enum kho_incoming_state kho_in_state(void);
+
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 int kho_debugfs_init(void);
 void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..eb2e4ce72f20
--- /dev/null
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * kho_sysfs.c - kexec handover sysfs interfaces
+ */
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "kexec_handover_internal.h"
+
+static const char * const kho_incoming_state_names[] = {
+	[KHO_INCOMING_NONE]	= "none",
+	[KHO_INCOMING_REVIVED]	= "revived",
+	[KHO_INCOMING_FAILED]	= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.name	= "incoming",
+	.attrs	= incoming_attrs,
+};
+
+/*
+ * Set up separately from kho_init(), because kho_init() returns early
+ * when KHO is disabled, and a rejected handover still needs to be
+ * reported then.
+ */
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kho_kobj;
+	int err;
+
+	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kho_kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kho_kobj, &incoming_group);
+	if (err)
+		kobject_put(kho_kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
-- 
2.56.1


