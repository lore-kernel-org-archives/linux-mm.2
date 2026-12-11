Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16ACE606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=U9xLw0dl
Received: by kanga.kvack.org (Postfix)
	id 8F5C16B0608; Fri, 11 Dec 2026 11:39:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CE096B0609; Fri, 11 Dec 2026 11:39:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E3C96B060A; Fri, 11 Dec 2026 11:39:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 55CA76B0608
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D06A440825
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:02 +0000 (UTC)
X-FDA: 85532261724.19.A60DD39
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf08.hostedemail.com (Postfix) with ESMTP id DABFE160013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=U9xLw0dl;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007141;
	b=dJdOak2hIIRLt3UnYZmh23zgR+luclMK0OBvWk71SvKrcERYR0WTcxtoG/Bqu/sCUAxuIR
	F7Nfyr2fqsX4erBA1jeliz+v3k5kZLkhOSn9V5QDuwlEihVaWFJoJgIz1OuJbHD4aJl++w
	RFBkUXZITI5mSVwBvgj3g4G9Upg2v0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
	b=vPLcVDhYh/0BspwafjpFq26Ho+wk+gqP/KSzJsK6y6Yn7AZu326/5UtDwCnQD6aQ9cODqp
	wF6gib0i9Hg1OiiL0DKSea2ob3eBRBB4ydQswck1GBjGBnbmHXbUZJz7UeEn/8zbVGlZTe
	fsFz6zoG45oj+yAjg38xhi8aPHnIHVQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=U9xLw0dl;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c38cdd5b7so12590491cf.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007140; x=1797611940; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=U9xLw0dlCH03xZZTRjPzkWdgB66LzyTJAfLRxonoVgFKMOxQNNCnSjGtdL52ELxyoL
         HmhJKORU1Kngsc1MbXT0hOrHJ25llhhP3xVx3p+jbcO7OJLPjDj/StwAStkWypnUC405
         NsC8socCLzjJghd/s5GLfmSppB90r3yGoVCUt7dfj4mqZUzhPq2hjP+FJUSnzyDtl7Jg
         8K/pr0rGbtsMENBCK3OvT2hbokk56EaRijNs4NWRUwVVxRMTBem07a/x5iNfirAF7onZ
         pt4N1s90CLXKnEdafC0vdCYcr7WzdY75I3bFAIr5+1mFNKkpNiXhAHJARuzQNxAkEP2K
         W4Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007140; x=1797611940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=YXloYGmiJUD0WfiuW4PoDt1KaXwBgaSljuTxRXRh6Wy3Mi8RJNAP3Yk9xQy0XhrULL
         bPUMxcweEh7IHFWgzP+JAs6Wpg8+7rIa9omUV6jt0lsDcYPsMv9Jd7a18vC98EaGonPl
         kV/25l1y7yHVUxf2jQHcRSEXZQYKsI2urXFW3RQ5WlmxVkfDp0PSE2ZeWpDWEcACHZzV
         f4NDVhiPDTaPEW2z8Y8Q4uXz+ii9ak8Dg9S5k4Gxvohk8HUm7Oy4krp/kCY6K8b2iqmw
         LDY6A1sSLE9xELvZ5mzINHWHiJSQHvHM1CEnChygM6IdDUCCqv0nf6W+xDzPE/iVZN0g
         vZ5g==
X-Gm-Message-State: APuU4Z/JTMwmnXJjQgZ8aUjFXwaNTofj/gK6XXUX6IXv1fyvphNXxZkN
	ns3hYOyFu1h/lP05QlnQza1Va+ysNRhZ218pI6iTE3oQ7X9NaJ0FM19VHHvXAdN0T+M=
X-Gm-Gg: AZFdTZdSjdPy8nbeloftwI84K7+1yNKjx53l2Gq89y5hfxbVqFqTWC7vzfjItHf8mYU
	OK+FT9z4UTwWg2N9lYXXUAV3s/If+PA/Xli36dvGIJBwIK1tmGxxte3TVCRs+S+5nECZRFdRApS
	3xDR8ugU2siZCIy4JdgX9Yinaxzb4wppeXmL2Qswgwd6sNUYB31WJLBjWU2Rcrkt7Gs2gPDlC1H
	HdbXXqwEHzGqzpeucgJvCcsytrmWiuQV9gKadlAvWkU2tkRHVMMSu3c471yPQEFLD2M8tA5Rp+v
	q5vZV8Bq7KpVws82IICb7LM8ZRNTIFafDu6l3QL1KMXdViTD9Lypy4CVCzCpaIsjBmC0s/lG4Cl
	2lnxDQXOSRXCIeILcv/vDN8iYoHe2Enfe3OaWFJ0580EDb5bQuqRSM4IR58of+Vm5oiusEk0/T3
	TKvEJpNYoJletLj+sW8tPT8MQUwfcdzqAb0I5YcLeGDkwbrT5OPUfhsa+sVtlj01fczvTscvmPb
	0uYoXPK+J/jIruH3wSA5UEsxPPxHPtgFfmHLJeCBRLe71lTGHuYdviTg00I7U22dVhZrCo/+5Lu
	lkbRAtZ0MwPZnWmTK1SBGw+n694zhUFAdUTIq7qEaTSSNd7CyivNgmZOApkcA059+IJZ8kR63f4
	RgGlm5hE=
X-Received: by 2002:a05:622a:1391:b0:535:8519:6ebb with SMTP id d75a77b69052e-55e98fa98f2mr55838381cf.4.1797007139741;
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:40 -0500
Subject: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1595;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zLYUhD5cc3Vidnfx6xRsFDaaLs9SlElkLFx48TqALtQ=;
 b=UfJxYukXy7+In6lLdbACYwNk5FP3DqA9rmFtFKDaFpS2g9EozrbQHhberIYgA+FRxHG2KpzCv
 bwD2NYYDYM4DERAcLHtVnh65OWaO52L8fPNoSmEYyf61OKCbUEV6ITx
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DABFE160013
X-Rspam-User:
X-Stat-Signature: mwo67os88e1gw387puk13hsf31dus4m7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007140-108493
X-HE-Meta: U2FsdGVkX1/MXwyuqavAcfHpep+uXAoqhuwg0mUtuKRrzrUsWl2D3u7qm6K9PVgivta2fXR6XeyiGPX6dQFruK5LEi873H3VPj7auIZ7lEGT88ExP9PqLG/UVVY52mUOKULW3pjysDcUN7R512ahXvXbf+l/YM4/NoZM3SY35qomEnDuWo4JzmMquAtVRYKIz5KDpZT8ZIYvU7v64B7Iqrd/JMFUh6EzqS7XlnJomcAooz891WaD8KBZ7/OEqcFCc1f1TWzuuh3fZ2Wla+ak5ze+XbHjfyw6ZM8meRWMTeCn0c8LHJHBKV/NKEqLZHLP/OihN/XoKudk1nclju7Spws9/TmHXAbzxRCQYjpPPaF0uCLS9xjwjEcEr51HPKjywlTWGrX5K2yoPIN7vsaqs0LMHKIYMXSXUSxhWqfZ0KDwRaEDKlAExYCUugVuqA/5wc+jspS/WFvcv4zR+Rlv2s4J71q8rMYln661o4GmWq5RvrzTidxO1Vr5T4644htNJYKLiegltSrj3qH33t/aQQo+gwYdLaU2J1e/lDRAWUzeIB7aWzKWvfeqAa/uFXcUC7by9C/Zma4N7Al9bt5BS/TbefI7CcjokzxPayNGA3EwFjYxIUcTAOMxLXWfyg3gmeT0OVmkRMHg0HgbWc6JLNob+gfUrR/NoTMVMJWYdG/pCSnpK2vSISrCQCTyOD3zQKaUIPnir20w4iaptf35hDPTx7WIap7N+yJoUUpNV4nDRM1zOdP53cDnTQrMhsFnsXlR590M/nRYhfK0J+oXbirYh/fvN9qZ6dJrST6HRWX5n946/uPilZo04KPv68zppnBSyJpqu5imcrddG1HwjvIDuoxrhFOP15I7/hyeICBG1h8l7QDovorCxRc12eWJPKtG6n4xWJj3dOvAnrkLmlJoCSekMCF88JpnTkqyFZnFTVWDoP6DCB4w/p0grsp6ZbLJMCv/KST4AbU/79x
 q3HC9miT
 TZHaxJk8V2lNSjrDCnUtYzlJxMUGafxT4OqK912tB+cpTZva0hm5MnELcFs8r1mbOwv65gHaWWmfwjsjirauzCzmUyvqV/bre0n1ZfF6OILv0GXo1x9zK5iM+RTDKJjyVaIC0YK3VESaXx0ear+aG8nACDub+nB/Ry1oKhHI+gbgOlyBQAAO0v8g2Go6yGFjbTiFDcrTq21tH2h+MPHZ4uMS6cTFnfnvaJhtcLk1lZPTmYlxetEx8twYIhn/Jwh0kypYJC7+5qH/s99QAusCh+2u4SW+tjGwB4xF64UHewk3ajkqLMQ4+2cMRzHdjy3abGAu2ibSQY6AWEK85spCJuCp0QIkY2ROzIi9U3FkKD8W8iG3SAM+V0Zwop53ToJufMHBgyiU925OGDbce/9gllQFGemLgOrW8tf461LRiNgM9RO28E70S/zrX9dy4znCuK593ez4U0iA9wip6zkuGyTdQYkS3oA2Q+D+dLE/TTBVDmY68yVz8hR718SmsZJLyz6H3BVMI2RRK9iJaZ085GhzJI/YFpN7Q/Pl6uP0+AhDTuoFI2hg/nagRqgUMGHyQebIcSJAwiHWr7XIDVLce/GB9+I7LGAkycYdsQaW1nTzyWeV/gF9n0WXefJaNVE203OvJhCqkIr3mS5l3p/uXfCFhVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
maxnode == ULONG_MAX returns success but leaves the mask untouched.
Rounding maxnode - 1 overflows before the output-size check.

Check the bit count before rounding to reject oversized masks with
EINVAL and keep the copy within the existing one-page limit.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a126c3292727..bc05562ddbbb 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
 			      nodemask_t *nodes)
 {
-	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
+	unsigned long copy;
 	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
 	bool compat = in_compat_syscall();
 
+	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
+		return -EINVAL;
+	copy = ALIGN(maxnode - 1, 64) / 8;
+
 	if (compat)
 		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
 
 	if (copy > nbytes) {
-		if (copy > PAGE_SIZE)
-			return -EINVAL;
 		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
 			return -EFAULT;
 		copy = nbytes;

-- 
2.56.1


