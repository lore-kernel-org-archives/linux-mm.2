Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B70A606A69C
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lbLllJ5V
Received: by kanga.kvack.org (Postfix)
	id A78276B05B2; Tue, 29 Dec 2026 11:20:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A27816B05B3; Tue, 29 Dec 2026 11:20:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 916DB6B05B4; Tue, 29 Dec 2026 11:20:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 482D56B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:20:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BCA82160938
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:34 +0000 (UTC)
X-FDA: 85597533588.22.077D322
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf19.hostedemail.com (Postfix) with ESMTP id C57AF1A001E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lbLllJ5V;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561233;
	b=ksKT8Dty83wJgodG+J4gQgcKDm+jXIaXGPfm+1OFFQgCki10ppW2aBuFrK4uP8YdGzD17e
	5cfyy9f7xF16a+FIc8SCa5W9GGZbklXcld4qMlTyYZPy74weAwAbnlsuHkAvrVkE3+P1Sg
	EHUcjKPM9w3u++pCskhd8TCbGLGmp4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=gAmqgU6/TlgokmYvacuLhE3NKKKpw9M37XabAPsVOPiD6AIpE3wVm1FTisX3vBMxT93MTn
	UkGPafTe6RcinPvKZ1Yu6K4ByMmxXmczHZAjVymRIeab2xMwMietHXxfYeVA25+EBXHwa+
	iTifPTpvzfLvJQGF3A4J5DH/aR48KxE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lbLllJ5V;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso3814206f8f.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=lbLllJ5VDKUJsJmuUFX1vRvBHjlltw7jiVcB1AzZSzwl68XGszqF3Mjg3S17DqtJEp
         2L68ryJsA2KmTlmfcNgWI9tCftt7ntq07S6yBqquUVlTlnzjWL9vCk/URx1DHW8Y2mye
         xTYzwyCwQysnPyOIGB9wotVxa1sSkelgkzJ24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=oLJgu0d3DmNa1g48ULxxQPt4Nr802am/Mioshx5katHaAk7/uNEMUGlb7MCQqMVLm9
         JITHUy7ywc93kafv3zBITX6OMqd2ZlYFt8PIS8WotC4n+I4Cxxbe81dOiHEfxrcR0IQ1
         eAsbTT9KL05iFYwjMuVrX795z8SJ9nr6a07uXh7pxzhAB0rI/DpisD1px69UyI+7r4x6
         7l/Y2dfQSEvsmkm3130tW/YGKT04evznem1fm4FSdmopwBKmjOG0s1gwVexBfL3GcaHP
         lOFp/fG1ivnnQzV+kkbg+++090UMn1HltNJwJVC7PTsu/NDJYMCBjx+EtL7s1jhORO+N
         JEYg==
X-Forwarded-Encrypted: i=1; AL+hErFaTsACg90jDbxvvdCBTYgU26U+pSO7o1dt9y3FxxzIaFgpejQVrO6kYt9TPZEBR5dVp8wCEvOoOw==@kvack.org
X-Gm-Message-State: AB4q+uE/eT5eQduyzYN0V/s6swVCRcSDcofY84355zalNnymuqWv6KPU
	oNukhQCsPNj5Sdg7M/pC/mfVjhzpK0IVeZ84WzXoPbQKmNGXuzrfZjdPgKdlUn8YyAU=
X-Gm-Gg: AZFdTZeq3WL51oGRSKAPKwY5X8JfI4obulv559UK30+7p64tnQTCAIPlGc/mSvDFIVY
	5dpg07LVI4RKIJ7ZkoILXSui/QvFYaVZEkiQ/8Temv/tSOOoRYhHclYV4YWMAKrj8ULCaYVzt7L
	bcyhsI880tyReIm6TJkRqZhyRVt2m8y5dj5BFlSWZCwH8TiLbNIHP06A/w2zgFXMcwqAFLDHSEF
	BShkVsnEmzSHxNErL/DWbIfrFg2ClDHCm+YBG56pXiKElgoIGLGzZzv9GZ++kpbga7oX6vZeWzt
	JuEPelreNlm4XcBU84hvTWx37apzEFQY3GzNhso3cQZwXohpqu+5QCu8l8+FnMnIwnFOqCTguVi
	/7AySeet2gkjm/uD7KKbdGtmDDZIkv2QPN9DmSwP8luRZXxWuSxjT43dHOuJrFMpEfItyYZsZwW
	0eaZR8UVe91h9QogYrWJQoZDfs8Ci726QwwBeMV+ZQGhAXE4Orf+Vv7Yd7IfMBwW0DaROMV8W84
	4tvwlhqIGMGShiDeVBnpaRmonfMlrjS91T2IKtRY9Z1LTLaO2JC9kkW//330VUUMC6LbwRYA1Vg
	aWv9buBy2JTO5JdXlWNAKnQddSwbVS7RPZv1GUbnlPSO6BtfFeiG2kMsMTmaByoWl4xfyob/7Ez
	VbHX95csToqlJ8WrO3yOlyTG29aJhGkMvQbW3G+1al6T/0Gf3bKNpH/Qgt/w7vykXFITJWiQBQK
	r+ddtSpEGPR7Tq1+RuDUoE2NPgs3CTGLTv31T/XyRcO4wenQ8Uo4Czp52FmGxbHhepzTARvEW4C
	DFrswocfd/PiA==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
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
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C57AF1A001E
X-Rspam-User:
X-Stat-Signature: y9t5rjyrcmod3k8xjpcxgxa7qzknw8a7
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798561232-373832
X-HE-Meta: U2FsdGVkX19AtL1iwOEXgxIqoANCrZIGAHrYxeNb232BI6n636ISh9n9raoKDl+JQW54XDWI1UfCNUVldNhYnT/CiQSJ6+xYz8UoAHg9fr45FRLMNvgJSj8MNkj3rcyZoodoKO3uvt5MoybJGtxv+JASkeZ6P4yUQIjZeq3jAlme0FJHT83XMGZzQ75KmSSDXjpcDaFg5pUAMHfo3ElZbAbY9184K9phJ41RZGWel7Udx4sg6z7+UzibpQzx+dmXV1WHnU0cZPnHKGWH/zgmIgwjO26U168/NRYsssOGeGrxA8CsHvX1/d8NyEQk7ZFqSHoKEl6o5n84RJHjaon9DDD5EqZ7iY4H3bIPCuugT9EGXAEXVMtjU+9RfdGdDrF/pjHMFuahisMdMaOsifEIlXBqONwYUQ+xTQMpSKGcZY0P5tTNa4JEkdEnXz3V9HegBrZdLHBujPS0yiEsN7xc2rzuI3B79jHWbevBotXIvdMVxacaHjQwo7/SXS+ipquE3ilhJEEkBlt14XmrIGnDSN9ZvViqcbz+SafclwvDCOQnJMIZTEec+GhZ/jk3xZtGL+czeHAo6hobC4i6aUW19ZZAqvMBdUjfYcBIxydT1D6JXZSz7U+iJ2ybpNb4RwWmToaDYpv0m19x3n8iHjge87pppZP6OeF+uIr3B1wA7ApK/h76D1QR8+qekymCdjAANejxC31LRC+DOqlIzEgDjCTxba6fGbEAqrAcY2b9uxgPwFysbFGvIe8XHrFKz8fzEmiMuj1IvhQySCideM6IJxH2KGQr75hH0TYbij861VHmtk5vGjtNoRROkyBntPM37COVpip+XmK5mQL4NgWEhDihvHp5Ef0JIm1p4vN8J2LOFjAvvSu2rcY7NTm/CdIBYh82VJABEKejlI3FrAzsODckl61ABbp1lsj4avhZpTnimQdnEsNUrpV/iuKAmhTJPof4d+0BojS8rTcdpHz
 ckzG5FWD
 rRuVfbn4j3Uqpy4c8Px0iRUqI0VNYGZN5IrcbsDenBqcc6/3ZWVvJ4Uws0nj37tusQQ0vxW1r/szWu2Y3EjvxyY0+wKnbc0LW7e7V9D+iUVpql1yzQB9ROkOK5P7bLfJ2Ug9N1Pw7569VEmRrcmdAVpthCKgaiFFWU7IHNXqsokdy5uucvc9nTiSKeSKxZ2RpCCmWjr51LcuSNt/eeQRzcwwiNUS5KT+sNW4ml0TI3FN/3GVJRjAuQE4bpGzbcLhiZyeHDVOzu34DtToBXZaL6DuechUdQGd0p4oyeqerEYAqm2+2XMGzQ28Y3Yw9NyVjBsgalXM9bOc8nT1fU9BxIdT31DLP9wlIubA7oCBoQeVplILTVhEIeOGTAOuydfBXEBES7v9GSRWCvOBWMkhCx8JuxauNOc2js9is3igO09iZz2KbH6PladeamToesyoRjF6SlVgi46FfcjGdolZ6sx03AkQMGbo8sK/omJc3i6C+nZR8mECXh6XWICMT+6gPc+5JJ6gssfSD09CHRNufBOTpKEM5+dtroIs0zdeWGh2D2TJUWEsy4NMppynZEfymPgKl+8I89a71PrGDdaeibZuYjXBF3nnpQdTh1TW0RsKhDMiwGbPVB8qaGkS66T4tGkMFUcYQ7VQXwmXPvgr6vMRqsslQMd8F2vfD6t8UJ0uWcSAb09CGTP7FHZPG0oDQn6q4n6y+oeLlGS1crWar7SkAiKWA4HsWxzEnwYQAVxZ3OXE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.98.0


