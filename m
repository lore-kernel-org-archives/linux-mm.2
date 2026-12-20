Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57315606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KrSL6y7x
Received: by kanga.kvack.org (Postfix)
	id 32D036B05B6; Sun, 20 Dec 2026 16:41:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 304676B05B7; Sun, 20 Dec 2026 16:41:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21AAA6B05B8; Sun, 20 Dec 2026 16:41:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9243C6B05B6
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0A14E8128E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:37 +0000 (UTC)
X-FDA: 85565683434.21.C4147A8
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id 229661A0002
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KrSL6y7x;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802895;
	b=Fwbx8juaABDsQBm50VN+5ci4HDHGIuHCwiz3EOSm18dTiR7MzM4loxhqQJrOvfPhcw/wmJ
	UGH7egS+5momHbb3Kh4OBqykdSnohqStw0Mwx20YZ7GSjfC2X2DQj5qd/Qg+htVix3E3ly
	CToekgN1QZsZXY7kG6edsHYj9En2kuw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802895;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
	b=XH6N6XQwWyGOnWy5NlgLW7WrMvEjWUrQnm0yb9UF67Y4STvHifN77IMWHyXcMoaeSEFj5O
	DQvnpHCdQvG2G0PY5QtEgs1ulfkCY+S8LxFhkimSE/R9EDqCJDP84wBK/sx2m+gI0qVQQO
	iTNLeDvC111bTwCRqzPgzjVuTzIuZkg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KrSL6y7x;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so24892575e9.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802894; x=1798407694; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=KrSL6y7xkF6QXo2Zuc1/yf1I7EbXGjlkMQtV7hdmwCIeUfLqZa7f0jZcTNzDFfh2ai
         7oawCULp7iEvxTjtIFksFto218Sry9Lafg4R6Vt6B/7OgmiYNtbV9BZTBljJti+pcRiB
         J1TcgcM2MzlnBMPAQINlqgh5E6/sGbKiYvJ1A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802894; x=1798407694;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=NiUfoaG9NmNWDXDE+97atICANv9PjZ8W6xc/EDhMG9konnS3txSGn9hbxgKa4bf+UV
         8KWTlGdmIvU83x2HjQ18uvd8HOtYnYrhDe944A5xcUt9kTXv4yRGVcFr2BPBLQgkoASW
         XelgQ29nLtQS96vj4lnGnZcr8QYRYHLN3uUeLzhi1qIlp9bS/rIpkoezFc0Z/Bz6S8U9
         3XpBv9qGHE6XwksHCFmn2Bh5MWzfAlqjMV58EyoFFBaLoR3TskafzvrUbqK9zQ2xeTnd
         ResKtF+AqjkKeGduQ7xiRivZ2vpkEwd4O4wFtCpBWlTGvPYaBdvUlGPU9hDxxdQolayG
         S1qw==
X-Forwarded-Encrypted: i=1; AL+hErE7CGIc2BdYpGT4nQr2rolzvBrkXr5GkUyoV4XZhtG3v32WEe/4yFj29cxa1MZozUvUhQBv2gJXfQ==@kvack.org
X-Gm-Message-State: AB4q+uFAxbfoBbrRIWBiisNS4Xu4jgTNDrPs7pDf7qvKSL2XIVqtQ5VK
	ulkNfQySaQpHRTxbEH1GD4lWX5kAFUEa0F5DY5p9feck9io5+hYMiYBsPd1G3YTF2Z8=
X-Gm-Gg: AZFdTZeXMNZ7kkFAbjq8j2M0n1N11IyDa0MJzvUrPTF4ec+iwagfV/M6teKs+hiuZw1
	/sY4Gty5SDAYKNgvVczcD4o6Mvtk3tN14QrGjcSDR7banLpC+XLuxD8TiEUpTmbTMit0CV+Y7KD
	9TYjGFCiGrVk6PFNJ85t8+s3M/7Zn0vFi27KgNaiiJ+SuA7QppXUqNrBrxqrdygLwFTzSZRo9MD
	Lk2RrOAhp1nrp8h/C0MoXL/GeImAUR0ZBX2hjRNT6sUwSjnVRH4DjjkhtarkHthZWNOBIN9jSy2
	moOA7YA6zAQ7ePLEzUfOwEfvQnXQRY+6eu9DpHl6+O6furnxAwWBJqZqUreGESdaowloMPTigEh
	AvIKE5DV9Y6lBWll9iB2JwYwXJEfOE+vym/5GV5Ppc1tcHNFJSxTFa1XJ0xyvlHI+Tbulw5uq3t
	fhQeW/qj452j2DxqUpu2egOpZkJV5Mj1Er08VbHchmhknvLHB6R0IrYLMDa1x/0W6UeTjPjyuRb
	VxK6blZVt/bWWNnTIsij9IAtZqbQoXk9O3ISOgw5kFMj4EHvOUv+Yt0goeDGkpKQy/2BtyCdRLz
	6yIEOI+lziXagK5+xwgWp33zZXy2vj2oEbRg0izM9yKC+FQm1YxZoBZJRSpyLlk+GTB2BfK+aBx
	aCW/vTApm5sACNyG2JQ07KC2IHBF/VW/ZSZb5RNkz863EEGh5EVkIChiiaMOfsN1viwC1kiEVFi
	pKjA3NbnyOnZdaGQ8cZ9Ml/gwuGcjspmDwJs/BAcKnovrUUUT55dQLoHdKjIJrqpSnl6WEnhZYS
	kVE1F0X/ONGI6OF0xKu8wAEl+5S1zcXn59L8EftPtk=
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr44155725e9.20.1797802893749;
        Sun, 20 Dec 2026 13:41:33 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm12584470f8f.34.2026.12.20.13.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:31 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:29 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: cahz949ziis7kj98iisgj3x3he777pjh
X-Rspam-User:
X-Rspamd-Queue-Id: 229661A0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797802894-746815
X-HE-Meta: U2FsdGVkX19j2KqSlHLRUC1mCZlwc69X7YGdQ3lqbV19DMYG1oRFiYZd3D6gSZ9D2PjxHP/qIMdcyDlXKR1NmLTk2wAE08Ocn5ekCKqkJmKLDkuYbQdHrwTV6O012n8RJoMELojC96DN6IaFmu1DSmwDoNzSAfL4vSErsJ4YBggXC7KIJaGOZiEwxaFrAanXRVsZixZqS87QVLNQ33+4QCjfLGVtG13nt94lBUxAlWpDf5arNCtLg9WK29LOG1VptBheQ/SoYq4/fjcGaFZJ723sba6wfO88SvYKG8tfOseSCfFDj7zCKB0x6X3T1VOqtcsfM86eBE1ttJ9oaVDVONw//oQL+zJGL6MWNoAxJy1mFsZp3MdKR/Vs6XC7T00V+zU18sSkTukgYWu2ufJ9xFaCvGNKsUetvG227iRkZxHvoE/XDEVKZUS15Ho3X0MlEG0yRT0nUc+gubq41ecEJMxvHZdnzOdlHi/WJhNFDBrzxw2jw5dWBXAh2RQ34z8F6Jk06XgS8qRfd6wkr25zOFzrCGTGSzHycSTTDdG7zwy2R0VPP8SP8wW8uPvqq8Imm/Ewlgga9tuV6CWLkwOOao+EKcTyG5NZVjI5miSO+DE+LLlI5c2d4ai7exJFgv/xeaFcu3fNDNWiROIyZ7IeNY6zGq4us4q5RZ9K/AI0PGWBSi6ev61GMMEi4jTe/Z/xn/Sj41e4jn1m60gBdTqFzI4oBf93ALZPMgpa9Gx1Op0cMNZ4hcKGSVbo+o1LvgEEpuQyWKWbLACfxPEhy3n6CH6zsbisRcA9UxArjrMuW146PQp4NnRfZRSppvNkhzbUNbCgYMH3lEPafH+cu9yR4UKOeMZzd47R/DR9K2NSI+ASLSuhikNiscjoGn6ljtcZD4WOJjceO6dnOpyQeRVFMeh6kotFjqM3kUhHAMXvROiAzjHGd7HmiWrENwd/mW+nfXSB+rpf2qoZKzVXOft
 /GOwqct2
 jpqWoi4MrHMPTUQwF8Hk4LaVJ55PmwUNQDm7V/nj6dRpIA8pZL5VDJyDImAL9zuKQWYXcTcQ9l/G3MNBC2vJGuhVkfUdEOC1l4/w5MOZcL2oerEAmlhhkmP+eCLKGUpK6ce8xFjhp3mRE/NTp0zW9w6Fr59dCKacBlA8jd3sfkHVRHZAcywtwpVg4mZ3Xr3oUlC2rRcA3N3e2llIHbzfgdyV+b0v1l0q26rK1B1dnHT6EyCCcgGqbCrFVic6MI+wGVJwWsWxryMcFl4656wKaINTdpoTa00BvU5h3O8hiTjLaZAPPMqEOIpco0Ksv94JDSJn5WT5g7AqFgDFAJ3eTpUWWXBbuTXd5+Gu7Unqwl9zTx2sMkKp2K+r/KQajFRi7eaIGXCKYLqJLB/3wQXTEhAs1r03BMH1jlUIkZz58AyKvDaqbq47bxou8H9hIUyhLqd+gXKOC0R8q7c1fPLZA1p6TfnAigk6qm4Gz0twmtEcXFDKZtIN624J2ZhWKSub0bJxcuir0EsaQVj/21HSRYlNODtjz0CrwaULbHbBxv6xt7ak0BDJfhzcgRbWBP096FBDUYMzOpCeNBRMUnoPy9OwWvCSoKebzH/naighYWe5tv6MCRSYz9UtfZ/1WCW6w4jNoZDQWwHGEqbUQ3n2ISxqAxd3wYWIjIQerA+4tudm/weXbqoAZ/XRMHXk+bdA48mfKjHCEsTsfuUrilUYJnAHE9OLVdstf8+H+OWMk6q48Q8BV8maeKsxVjIO3W9UcW1hpNP3+x4Zj5H1H65oFUcunYGS+xwSvFms3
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
handover and completed the preserved memory map walk. LUO reports the
outcome of restoring sessions separately.

The state starts as "none". kho_populate() sets it to "failed" as soon
as it is called, and kho_memory_init() only sets it to "revived" once
the preserved memory has been reserved, so the error paths in between
don't need to touch it.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. It is set up separately from kho_init(), because
kho_init() returns early when KHO is disabled, and a rejected handover
still needs to be reported then.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
 .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/kho_core.c                  | 16 ++++++
 kernel/liveupdate/kho_internal.h              |  8 +++
 kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
 8 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..f485c8fd994a
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of the incoming KHO handover:
+
+		"none"     No handover was passed to this kernel.
+		"revived"  The kernel accepted the handover and completed
+		           the walk of its preserved memory map.
+		"failed"   The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1f9facc38bd8..886e8a8e155c 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		"deserialized"  The sessions can be retrieved.
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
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
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index 1db58ff72bfb..39e51344a373 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -2,7 +2,8 @@
 
 kho-y :=								\
 		kho_core.o					\
-		kho_block.o
+		kho_block.o					\
+		kho_sysfs.o
 
 kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
 
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 22e4d11052cc..064ad54c8e91 100644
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
@@ -2037,6 +2044,9 @@ void __init kho_memory_init(void)
 
 	if (is_kho_boot()) {
 		kho_mem_retrieve();
+		/* kho_mem_retrieve() drops the handover if it fails */
+		if (is_kho_boot())
+			kho_in.state = KHO_INCOMING_REVIVED;
 		return;
 	}
 
@@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	bool populated = false;
 	int err;
 
+	/*
+	 * A handover was passed, so report it as failed until
+	 * kho_memory_init() has reserved the preserved memory.
+	 */
+	kho_in.state = KHO_INCOMING_FAILED;
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 5c3cc7ad784b..e0eec4260d4d 100644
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
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..8b9a70f171af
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


