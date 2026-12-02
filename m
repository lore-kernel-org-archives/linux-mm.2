Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BF24606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mvvpD69k
Received: by kanga.kvack.org (Postfix)
	id 313A76B061F; Wed,  2 Dec 2026 01:32:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C3EB6B0629; Wed,  2 Dec 2026 01:32:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 165446B062A; Wed,  2 Dec 2026 01:32:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8DCDD6B061F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:32:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8902B160127
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:14 +0000 (UTC)
X-FDA: 85498073388.08.C2CBE95
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	by imf31.hostedemail.com (Postfix) with ESMTP id A886E20002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:12 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=mvvpD69k;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796193132;
	b=iFUfjHOTGs1jTf5iemaS3eE367M+Muo8y3AR4C1nWq3ORmGWREWVn/lCXH/0srbmmA/QUG
	dcqZgdPoxSOKFCi5P6MmCAd3NNGRvH1JPZpWWpjlxuP3ysw9ZERAXYPJCmguRM/n4tP9/H
	p0QNUSIzXuEqZQ9g1zqvj18leMxRS8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796193132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=;
	b=8Kz3Hd4pz7/XOPolpP6TJwyyMjkiKG3GqMSCtfI3MbLIkrHgXmeBRuJ05h+jGund9VbKVQ
	6Z/haKRbrEYJaOcOm05YemLrlklRzmsx/7fxCQ5ZLSGMf/ABZ89cxa9fK5wGyMQhRS36+h
	yPCnSEGcLY9HzEMKLxsU3ocotFLD0+w=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=mvvpD69k;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db5e13b0cso11917950d50.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193132; x=1796797932; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=;
        b=mvvpD69kE0O143q7UwsPXO0FTxldIdug4/wziuAOYzxTwhrz959sI94JE9hRNDYY/j
         GLtKNY/Hy4t+c3OMp+oMHj7BW2XjSTWpJ+CXoGS3/tzZJ8132xicTNSuFjusxnhtgiT/
         QfbRXqUyxCNhrzhtKu2JMK1rfEKpRwJNDWBLk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193132; x=1796797932;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=;
        b=BiHn98hHXmTLEYYnQY0e7MRuEXmhF+Ro1or/uI+gzhC5iiZTY6v1kNGnAJH7M+eT5K
         5W39ru6Y7yXBS2TVCfoJzLARI4YCAlKxUr11YGN43tn0skdRXKqGP1w0A/+ICP0YK/Ia
         6hvu/wD4tRKovWCaps7MA3BrhwMJCxbsL8WnAWqmEXZK5wGjzTwI8LLkDgwWf+4WrAxP
         MyyJ7a+7DPOhWCMCSf0HOc/q0lPOzxs9KsRBrBfnFTF3wwqSG/KNspkV2VsE3uAOIiSZ
         mKml/QBDFHS8lkcR6XdV5lY9DUJDKGI0+CRGly8bH/E0BDVBEb5Y59c4cykQHTz6zyAU
         TkJg==
X-Forwarded-Encrypted: i=1; AL+hErF5gyhdyGnJr+qoOXX8oKXcTjllHsAYJHNIs1RnzH/hlRG2qgqcQNfKLvuRXP+HUEoWEklPDYma3g==@kvack.org
X-Gm-Message-State: APuU4Z/PuZHwhJHCtwZdTB7vm/LKzHAwWG0m82FkK2yq7CP++HLZwegC
	0AGE2KHN9ekO4jtjsA7WkVtKXRIC4NfL7epZZCwNIiHYNZIoO6o0VS/7pRfcBMYD14Y=
X-Gm-Gg: AZFdTZczxhk+nfJUMv5nHya3Nm4wfGUOpHSbAahcPkIVip0776Em7SExQ2QZbdTpw3C
	WkOvogatAwpQunGqRpA4LSJyLVibO5CXVJb+AVEjhZxnW7uuLXKaMN1BiWakHgdoVclIlN3P7o4
	ZHLsNKoM+6qByTHBgcF6j7plZxVDlIFKI9SVaFkGYQanTl8goH1jJGO9I6keg6uyk5a2i2FEvJs
	7Omkjvi5h7ZRk+6gwvQcZDtfFGmUAidHI5W++ADsHSgnQwY9u6xQEe3+yv7aj0ec1c7x5/KtXBj
	iTN7JTj99Wp0n6O5Qeyn03Ewrd8ACMI50L9PyWKVXcMorMYz+lSXsh/HURU1OTL2cJ4Cezp5RdU
	p9UYSLfBht+0eeuZ9PFOay6aTkt8LIEf4anPVa2dWXxx/FhTZg6Hb+/qPBR23JYZznDWYoS76DQ
	WefjuM6c9uObjnDuKnYnphy5QvWqzeKepAoKImUyOFnzR8HjQHdiZ8tnBBBc3Y5hN6heA/M6khC
	9RpaUdqlvisX2X89aheIuoeF9tkO49X+J7vE7bbrxAatte2FqHHTXx7MYhnaMWAOVR/CfDgIsdv
	wiTqPyD0xMDpgSNIffjTrEpSGm3Q70SVcdknIIkduc7owPV5PP+IVwr4GAJmN39OjVDUAUe5Web
	tUWE7AbU9UAr38JhT+nOP+MrYMj4cgs6FC50vSPB309kcEMHg54oudEALU5qD1QF80zcwKgCZhe
	YHL7eI2MXjs64NI/i7o++sET+P/1bJG3mIPryDLVaSuKWr4XaCQaHXZnITdN+HePPKzDajws62u
	D6OM4S1XdbLhji5TvSnumQ=
X-Received: by 2002:a05:690c:6f91:b0:8b3:4db3:ac8f with SMTP id 00721157ae682-8b52031bb93mr137617327b3.11.1796193131830;
        Tue, 01 Dec 2026 22:32:11 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155712227b3.10.2026.12.01.22.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:11 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:09 -0800
Message-ID: <ac61194cf889a29d390438b68ee9fd30e28d468b.1796126791.git.chris@chrisdown.name>
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] kho: skip bootmem setup in kho_init() if bootmem was
 inherited
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A886E20002
X-Stat-Signature: cbwmmnqa1jbzjjupma6pph3crt93rp71
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796193132-684838
X-HE-Meta: U2FsdGVkX18oM8HTK6Qj1kT0JvFsvjydedoRBlXTzZ5QfAw0ZXvNdPkvVKvvXWSy8kKJ3bPc9cROuV52tRoFlKWDd+c1fii3jCag/bUvGDT8clD3O0Qy1MG8N5w677HvEto6xZzvZ6TAehvcVrFR05R12S00puF9ccPw0TBszlwdqkjnDwDo7y8D6kLQmdz0eCtxGvKcxXHNkSLiFzBebPpZkjnHs/4BxHkHVzzMMf0ZdLioa4B54DoATEb+Ww18St4OoS38RVBkDjWLscFdusTxxZ/1wcCwSLH327UAN8BDA/+7MRN0qNfpgKDsVDR2lYQbWRiIGUiCkH4ZvwocThgCzwtAXVm2RBiWzCqmZLiBkBcolX5xgvzrOH/uyeSBqQlW8mIZMyK+cp9zpoK1Tf/mLkShSHuTuFu0fbVjN63p1fchptv6JIjXIBoy5x1Y9duHzYbpl3ngu4pUK2tAg+9FY1t1SyMDSRfLix5Jz1VbtNI++LtXo0cWxqHU7xTMOPz4dpEe7fqdOBwsSamjjVNKIB5LehpHxqERhdq50eROUYg2/iCYafkz7wU96xMgkMjdwZ/peh/0muczbsJbj+I85KjlyFdeEkBLwkM9+gRwGM1dq/R6tyCi5GkVklhWs8yy2aY9OBHJD0iqQEzxxfTkoEW6NCx2GoCRePErBKqAqiMgx20tqGRg0HH8Jvj1Tyc7WCktO9lxQ20Gf2OsVfBmZzQcBRNuP7kxV2eM/qS18j2qb9KiI6SziNy3kzTJuDeFf1K3YiA+s8WKMA/Wb58fVOEgqxaeSOlOQOgaz4eljSAQjJone/+3XdPL0YWVQvRQfIEwBtHqAiXPaCIcLQjme0zb+0qENb1ZTDRQhAU5Xxf7xZEy3ryXCS8E1q7AL1IQaKzdxJ5aVrfdfyq4l+tNC0pEB30RnLpHkAVODR/VNVnLQyEYXEdxIQBcVPzHn8IHhdBEWkyWDLue+fr
 bVmJ92/Y
 e1SdIJDHJTHFQdWyku15W/CbnKplg3KdgkqpZEIezNyE+IQfIxhZ/mtec8I1L6pY8pAFKBYuj6boYa5yJ+W+SXRxQ0XZ1aDgvdCgk/RKRFd+cFn4pcAlQqHet9dGyWyws9lEbfVHnIS/gbuwVodivhE2D9IHK7YHiAL4910l55Ku488D2bVGA45Kfqqc0vqL7hi8jQ/guHal0wB9g0uW3oQ5h7/zAD+nArXflKSCDe7x65FjaYfMT6q0Fy1yoxpbSatjHPsWruZlV0AXMIBl0QNBUx5f0CIjUHhe1UAj8yBDHi874c+xVmkiH10OR0FNY7/XvyHm3lDZLn+9PA70LMnWfAm808Ifd/nDV11l2Bl2f+Hw1qy4g0OcYDuoAK6014bTrpK40X9qCXi7/KmQsuxUROpwcZDv4Ux07SkqjXcJqwEwByc5vCDsuKineXEvDVmXhHheDOy3pcJfTX5a+9s/Nm/ffWpyCYqScOtbj7QVdLpUyUea+bQa3p/VaLEWS4D1kuVJUsZKl9XJI6a8EA7gja/sxoDbiAVZFBZaOB4OLWI49OBzmr8H7begm4cu1Jy6a09Iu2iIRDbK6X7ETRIExx16V642Y/0ekquYoTGcc7GwA7m2Cj2uOPR5BBuvb/noBFtp6nNy0MM5EE3/5QB+sRbvbFAUMuLejG95odC0zpze2o7tfvMiwLA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and kho_init() later releases them to the page allocator as
CMA. A kernel that was handed its bootmem areas by the previous kernel
boots out of them instead. kho_init() must leave them alone.

kho_init() tells the two cases apart by whether there is a handover
FDT. That doesn't work if kho_mem_retrieve() fails. It clears
kho_in.fdt_phys so that KHO users don't treat the boot as a KHO boot,
but the bootmem areas are still the inherited ones. kho_init() would
then run init_cma_reserved_pageblock() over memory that is in use.

Nothing makes kho_mem_retrieve() fail at the moment, but the next
patch does. Test kho_in.bootmem_phys instead, which is what
kho_memory_init() uses to choose between retrieving the handover and
reserving new bootmem areas.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412..43ecef317cfd 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1928,10 +1928,16 @@ static __init int kho_init(void)
 	if (err)
 		goto err_free_fdt;
 
-	if (fdt) {
+	if (fdt)
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
+
+	/*
+	 * We've booted from the inherited bootmem. That means this kernel is
+	 * already using it. As such, leave it alone even if the handover is
+	 * dropped later.
+	 */
+	if (kho_in.bootmem_phys)
 		return 0;
-	}
 
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
 		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
-- 
2.56.1


