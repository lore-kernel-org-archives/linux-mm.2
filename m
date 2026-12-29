Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0230A606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g6+fQadA
Received: by kanga.kvack.org (Postfix)
	id 0ECA26B05B0; Tue, 29 Dec 2026 11:28:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09DD66B05BA; Tue, 29 Dec 2026 11:28:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA86B6B05BE; Tue, 29 Dec 2026 11:28:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C25056B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:28:44 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 39FDFC0A00
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:28:44 +0000 (UTC)
X-FDA: 85597554168.15.180CFA8
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4AF13140016
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:28:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=g6+fQadA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561722;
	b=7E1t83xwqyvClRyh1QSnSQSypEdakddku1QfCHr4oVMdCRO25QAKOdfOcY85Q0icIQa2gS
	02l4XAocJ+p0FJbfIuHIK+R8IJ89zVYQa6dJN8MrvHoCGc4hVLdaPYrLjff1TChQF3ZvgF
	/wzpK6haVvFEMxnrdYzxNyVfQh5YRIA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561722;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
	b=eW/qGvjGIswLprjTzun8gHYBrrWZlddWsZ16jCFymJoevkbeswqq9wFX7Wvdvkb0pvojFa
	srfiVFqEoXourDq1ccjzYLUMpqwYQowkbxRSlmA0M4HxXhPZOk7a2584dWy7NQN3gaj5Uu
	FgtyqRbNviHE8+Th+0elD/WCo1x4ob0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=g6+fQadA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.208.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c9b204179cso18182421fa.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561721; x=1799166521; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
        b=g6+fQadAN/ngfT1RGtoqwVAnD7LlbJIgI12IJKd1nMvoQTMAF0qcCg3pZl2IYFcChG
         bVvFyrOTW74EN2NOBzU22QNAEFeVYdTG0H8qU7HOoiTdVVhnAodR0PcXvkXghp58Xnwi
         R9BE1MAplizDKsh891jVOuj5wFUC/Od9xRNWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561721; x=1799166521;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7U3iCvygvBzu1qd5So0rtKSn3kTdnirvpxSx7ROjIY=;
        b=L71QfGLjYMoFoHpi9Sg0Skc0lLkChKt6b0urKa6pvw0qopqCN6EwQc0ctaK8Cs/53O
         rUwFAyiMqnjNBHitvW8QhpthV/WLTf8DPL+5Djcm1DZHxatZd5DKOGnraYYBUevshBsY
         RPCGIq8W8TS/8OGlkR2BxHoQrqwVnyTDN37QW5LEuLwZPjuecQ6a7bIm3JAGSsIG/buy
         Etb6KXZu7k6yciggmu8C/V8ng4cjG3cAYVoiBUD8M+VdR4eM2krJgGzJdPBU18/nPfS/
         tFOSjpSEk5wUS4NdhKc2X8gSsKZVf4vajrP9/DTFtELWarZixu2xCE9ZP2G2rWzTyTys
         LhAA==
X-Forwarded-Encrypted: i=1; AL+hErEWZxMzySg2tXsZBChnddGkitiyKnnqqjbhYdf5A4/Jpxmne4352wbB8/t0rvEED0uafj+EM4TSWA==@kvack.org
X-Gm-Message-State: AB4q+uFW0cwb0UUL0x5K1iXUeH5fpPeoPklNdwcfZAGgQ7SQ5xzJa3wx
	FkMEvMOwt7psUdtpjHq/79mQeAq2Lb12zCn8FWiqmlxlS5bx7Bkb0yJFoUDd2Df3qClT5f06lP1
	CUv+9Xijt5Q==
X-Gm-Gg: AZFdTZcbFQBgQApbeh6f6/J0YfkuM1YdzjZhAoTdeTZ3tkVnjhYgvT+4vNDTjCsRsQr
	d+1SJA+3QlThzgAcbganfDMOEL/Ob4ZFG7ECVkahNvn/V/nZdhONQICk+24JLFYdHjWEfdxAKGD
	UdzAFhFxWhpLSJGLHovjDPilwemE7nlZJQ25NLPQrcJOLnuBZp5w8/aLt2cT6X/E3SyRt3aJfv0
	wg1gE+9JD0uBsOA2O6axAK9KO90bsS7VTVmYu9vxuLCmWrFyQ4oHyOn/dpf8y15x3CFF3+jEibc
	inaCT1fOxBccpNvJwOrJpQJkSaJOYpAy3N4fXx83cU0QOGMfvmj1Ilg766I3lgwT8VCAypmmWua
	IkPMq/U/k/fBEOcVXclpe+cahWPhQOFaAKsVuK/HQh8uZYh7QQOJ6SbwxJHbZvYipRdVIAlh2vx
	fqqEDEslHOUORqGKh+kScn4l3gTxYLqgTGQBV7dCoE/wv90HnQvykOgzZ+2qcz8rkCRb2z1Omcf
	1vuFETv2nHvN5WywQuw5Ko62f6U4MT1MEBzTGqq6xLdkGMAegvAPb8aeQfiku3g40powI2/Fp5S
	+8e/oqE7gCfR7kjfoaBjFwpgjJcRqbNAnKfnLXnb8MJqbgldSZOLK2kX1L+hsn/3kzZd74bqiKB
	NbfuDbQv0BfKawBoM6Vj+F1ERTTNcy3yveQAWelYHJzbiGksDGIy9PJXevRn8FGJWvgYNAyuWiN
	Mu2UHPNfPhcJhl8VOqUlq4UHuVgqNbcksroJbz8P36VaRWePWxL3dBOJ6F+SgOmXvTyNXBxagvj
	yeo5/nWx5Hz
X-Received: by 2002:a05:6000:186c:b0:4f1:61ad:ab43 with SMTP id ffacd0b85a97d-4f161adad03mr20309227f8f.15.1798561252219;
        Tue, 29 Dec 2026 08:20:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm14684630f8f.0.2026.12.29.08.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:51 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: wys1eomhshi8ee9uk5hu9k4h1wg4rb3n
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4AF13140016
X-Rspamd-Server: rspam07
X-HE-Tag: 1798561722-731842
X-HE-Meta: U2FsdGVkX18voxTmmVW8vOGfPP7jeNsxJSY1bnxQpF27qc4zdCeRU3ePGZsM2UYCvW7OAxR6DUbWBbhWeF57WeV98U7TzccDaeoz7wuHHblxHwKDDQpuc1sb3dkbNwWve86GRytAfQMDolrfq0v75ZRapC+WeaxoAoKxCKht/f4qTr+GYdjnbG21PGPqvZKLqllYX3FB5k1NXds4LQxCnJopIZy9/xOEs92ywdLca75Qqzi7LvOhb+iDBRVpeYlRo4sAFYJMi7aH1f0unHCAuBJonYsYJSC9qOlm1+GxZpn8SfrTQ4aaTDkkRpAkPiTI5tyToatx/UbMy29i+NsQTTw7b/32htGzEfmjm/oKYcftxVcnIeOmH/MOPfkxsu+NEEakfCwRTYQyZemKi6ESdId01a3WtmujTa7GpGo0xIdc4Id03CO5J8xApogiaSCwdtv1ttW6lOb0pgfNDhd2NMuRczTDIWELnW4oEmUp7//O/sUA3ELOG5xZwdouy3sI4ru5Pbj2d+lOlUw45n6NkCzLokBIzheMlU6/XvLdFcmTrXlL2r36MpR0GozfsRlpJe3BJc7axythYESvUJz7d/W4lhAMRa/UvHjlnIjt1Qrqyy+CEMnSNDNVpkPRpL6t2ZUpNvJwf6DnUyBozPYhQ97CKgvdBDs5QV8p6zovoY1+EkvRG1sQLyZJGE/o9Q6KK2Cwu+l1Ox1K2ew04G1gpDQjWCA0Om2iQlhUdf8DV6Bdb7x4/X1WWPH70q938XKEYISm5PEoNiYiVg96fXRLJ5sDcXQRd/bQk2uEbEQ431pQ7iivmuv7RTeZ2LvOM6Izm2tJmWhVCx4uUegcluNDY0iQC4HNb7Ou1vURLO56i4zFwpX1PQZOvGrZXrSMEFJd4dDMVaJRZD/gO0k1GxXJ7hsWqKBV8eyhQNFwJ5S/l3unwuNlE+MaxayEB8Z/lvLGzYu8h2ZI+PE8r6WGP1V
 ukxWGvTg
 fnLbrOF1KrVIpzn7ewURiuLv3rPPgYxYoa7yq8n+UvBza9DBduFHDcm/TomXZIsj2IxthiKNAGi2Hm3Gnlg0sN5M8FACRNzxEqS9DEpR+lre94H2aOqZcDlxuw5PXI5ogBRQ69INzqQ5lCmiZ0V0eqxg/xDpQ6g6T+5QJv4Qt7rs2k+fIeG21AI+sEwi6706RNAtEa/3segbM2ZIXOvuvDMKoI83C+NRzje1eWaHLZrxmWM9EEeQf35u0bdgrGLG3sDSdtUlaV2dvJ/oFfbgGfiA7n5OAeVnfPU2jD4WMLznVM3ceiyIUUqslCwoqNEGy536vJerqe5QQVjZIZHNlSgf07cU2awBiMHY/TsVnimypXVBXhoY4HA/NhV1MG2TWcmJpBSOmObU3rXV8WdHKFfC3kBy6ps9JMvedtpJz5PsWymwaBhRrbGJuRVFbQsX9X1t0yaJJEvZaqiGQADnEalaXBz8Y6bgcqhjwZkq+IDyFdC9AF9XgMfg5DMn8WKWIVdzyDiqhaD+5P4l3+Spmw8OjmL8oQlttAy0sazElAy1tt9IcAYgEPEUiXZuaMYSazaqWAm0tiad6Jriu5tn0wMIqihXakaY4f20giBLtAAym8gzdjJgIGP2MIbWkpOXTPuSqkW0zyoQ0dOnZd8fCDxPUMCLl+zEUeRQhSMgE+Nxh6zAiloJfyAr9kfyypu7KSLEfvqQa31AUQtul6jXv+0J3g/gWfz3e94XV89k3Ssd/r9gQluRE0wAb8EXvZvqbOvBoi2G6DdIaxUcEBvt940xketTGefvQJhhZTNiAy0kCjUnxuuzcqWZ/3dLh0os3vxktIroXxoS4l10ewA2KFJjOHD9voED+NkopgYwg6wxPPP3ZnRLsaOHeqffo4dinKlfvBlkNPP0LR5CMd3UTYdzBot0y18XT8ZH0tzRpLXTNJfpIdsl/k+8ebOHQVgrQyWyb+T0RVXLw8cNTj7lDCK7wSsLq
 7bwuqxlJ
 7gYWhW6dzksJpMI04kviQA==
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

Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
handover from an ordinary boot. "revived" means the kernel accepted the
handover and reserved the preserved memory. LUO reports the outcome of
restoring sessions separately.

The state starts as "none". kho_populate() sets it to "failed" as soon
as it is called, and kho_memory_init() only sets it to "revived" once
the preserved memory has been reserved, so the error paths in between
don't need to touch it.

early_init_dt_check_kho() and add_kho() can also give up on a handover
before they call kho_populate(), so they set it to "failed" themselves.
For example, after a kexec from v7.3 an arm64 kernel finds
linux,kho-scratch in the device tree instead of linux,kho-bootmem.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
enabled, because a rejected handover still needs to be reported even if
it is disabled.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
 .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  1 +
 arch/x86/kernel/setup.c                       |  1 +
 drivers/of/fdt.c                              |  4 +-
 include/linux/kexec_handover.h                |  3 ++
 kernel/liveupdate/Makefile                    |  1 +
 kernel/liveupdate/kho_core.c                  | 25 ++++++++++
 kernel/liveupdate/kho_internal.h              | 14 ++++++
 kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
 11 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..a535a394ef44
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of the incoming KHO handover:
+
+		- "none": No handover was passed to this kernel.
+		- "revived": The kernel accepted the handover and reserved
+		  the preserved memory.
+		- "failed": The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 63ad884ab34f..26f27c94990b 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		- "deserialized": The sessions can be retrieved.
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
+
+		See /sys/kernel/kho/incoming/state for the status of
+		the underlying KHO handover.
 Users:		system monitoring
 
 What:		/sys/kernel/liveupdate/incoming/sessions/count
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 2535606a0d27..51ecf29599b8 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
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
index 875e1f32d5e7..7219e457b330 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
index 19fc8e1714e6..248f8f616954 100644
--- a/arch/x86/kernel/setup.c
+++ b/arch/x86/kernel/setup.c
@@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
 	if (!kho) {
 		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
 			addr, size);
+		kho_set_incoming_failed();
 		return;
 	}
 
diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102622..7dadaf44833f 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		kho_set_incoming_failed();
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
diff --git a/include/linux/kexec_handover.h b/include/linux/kexec_handover.h
index a20456b8da20..329a4b750384 100644
--- a/include/linux/kexec_handover.h
+++ b/include/linux/kexec_handover.h
@@ -38,6 +38,7 @@ void kho_memory_init_early(void);
 
 void kho_populate(phys_addr_t fdt_phys, u64 fdt_len, phys_addr_t bootmem_phys,
 		  u64 bootmem_len);
+void kho_set_incoming_failed(void);
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size);
 
@@ -127,6 +128,8 @@ static inline void kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 {
 }
 
+static inline void kho_set_incoming_failed(void) { }
+
 static inline bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
 	return false;
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index 9e339f70cdcc..4bf545ae6e9b 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -5,6 +5,7 @@ kho-y :=								\
 		kho_block.o
 
 kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
+kho-$(CONFIG_SYSFS)			+= kho_sysfs.o
 
 obj-$(CONFIG_KEXEC_HANDOVER)		+= kho.o
 
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 22e4d11052cc..4031d6fd523a 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -102,11 +102,13 @@ struct kho_in {
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
+	enum kho_incoming_state state;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
 
 static struct kho_in kho_in = {
+	.state = KHO_INCOMING_NONE,
 };
 
 static const void *kho_get_fdt(void)
@@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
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
@@ -1918,6 +1925,10 @@ static __init int kho_init(void)
 	if (kho_in.bootmem_phys)
 		kho_account_incoming_bootmem();
 
+	/* A handover still needs to be reported when KHO is disabled */
+	if (kho_sysfs_init())
+		pr_warn("failed to create /sys/kernel/kho\n");
+
 	if (!kho_enable)
 		return 0;
 
@@ -2037,6 +2048,9 @@ void __init kho_memory_init(void)
 
 	if (is_kho_boot()) {
 		kho_mem_retrieve();
+		/* kho_mem_retrieve() drops the handover if it fails */
+		if (is_kho_boot())
+			kho_in.state = KHO_INCOMING_REVIVED;
 		return;
 	}
 
@@ -2048,6 +2062,11 @@ void __init kho_memory_init(void)
 		kho_reserve_bootmem();
 }
 
+void __init kho_set_incoming_failed(void)
+{
+	kho_in.state = KHO_INCOMING_FAILED;
+}
+
 void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 			 phys_addr_t bootmem_phys, u64 bootmem_len)
 {
@@ -2058,6 +2077,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	bool populated = false;
 	int err;
 
+	/*
+	 * A handover was passed, so report it as failed until
+	 * kho_memory_init() has reserved the preserved memory.
+	 */
+	kho_set_incoming_failed();
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 5c3cc7ad784b..7ca0338cce4a 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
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
 void kho_debugfs_init(void);
 void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
@@ -41,4 +49,10 @@ static inline void kho_debugfs_blob_remove(struct kho_debugfs *dbg,
 					   void *blob) { }
 #endif /* CONFIG_KEXEC_HANDOVER_DEBUGFS */
 
+#ifdef CONFIG_SYSFS
+int kho_sysfs_init(void);
+#else
+static inline int kho_sysfs_init(void) { return 0; }
+#endif
+
 #endif /* LINUX_KHO_INTERNAL_H */
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..ca6d17233117
--- /dev/null
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -0,0 +1,49 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * kho_sysfs.c - kexec handover sysfs interfaces
+ */
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "kho_internal.h"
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
+int __init kho_sysfs_init(void)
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
-- 
2.98.0


