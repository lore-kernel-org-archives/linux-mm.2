Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0113606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ag6RrseB
Received: by kanga.kvack.org (Postfix)
	id 3E7DA6B05B4; Tue,  8 Dec 2026 23:46:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 371EB6B05B5; Tue,  8 Dec 2026 23:46:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14FE56B05B6; Tue,  8 Dec 2026 23:46:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CB5496B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:46:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 01E96802E8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:13 +0000 (UTC)
X-FDA: 85523207868.22.F5ECCFE
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf17.hostedemail.com (Postfix) with ESMTP id 287D04000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:12 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ag6RrseB;
	spf=pass (imf17.hostedemail.com: domain of 3E90YawgKCJACDyFy7Cx08805y.w86527EH-664Fuw4.8B0@flex--stevensd.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3E90YawgKCJACDyFy7Cx08805y.w86527EH-664Fuw4.8B0@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791572;
	b=gdNXy1U2Q6+Jgs5SOhLe22uAJ5H3lSQS0BYhbBO4GaVLg5SV3FOekp/qemUxAct0aWT8S3
	M3YK/256ITrr/65MlzcEb1y9r+26mrMos1gl7YYNqUMhGOA4czLfRBArHpGDNmORKR5eBh
	xxECUFs57IlFoSQBpgivm88Gi0X0H7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/wsaPHDF/7PavrJphR5iwjaavOGiSMhia7YfNvfJIY=;
	b=mTIpJrwMt33PLO+smW5aCEt4SKB66/Mws3IihNYdyQUNVwPijDb00kaCLhf2Ux8KY5caa1
	R5Hielq/yqkYqQqRgqUFFdlFZywjHWUfPtfHOKdCeDuDwEPmWO9k3W4plvqnHrWOFppPJQ
	ZBMirYxyCANCjRpZU7uZ0C+ZCTY+icc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ag6RrseB;
	spf=pass (imf17.hostedemail.com: domain of 3E90YawgKCJACDyFy7Cx08805y.w86527EH-664Fuw4.8B0@flex--stevensd.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3E90YawgKCJACDyFy7Cx08805y.w86527EH-664Fuw4.8B0@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8520e83f715so671424a34.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791571; x=1797396371; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/wsaPHDF/7PavrJphR5iwjaavOGiSMhia7YfNvfJIY=;
        b=ag6RrseBZhDyjUwrAfjTuXteG8zL1JO0x7sFPAs0IUi1mlC6oZUP86HBNmjPFoL/Kj
         uXIrEeep1M4c4HIJ00Uc+CaAvz7fHKjAcdHwYHJN0IZKSwvURxMQ4YqWV/WJ7vwctrVW
         nd1bG/aMMJbEk5eTvjfdHJLIyvskOvIsmpxM6bm0HlogWn+OI6LB0JC+x9UcfUn8LFyg
         9a+tJ/Hdt2exfIFmKy66BiIgeb5SVPwtAybinee0maJWCIFyEVZ/Xe9cabnCOLDm/NH+
         bsjdgdEgffOLyy+sfucjCNw7CPEeg4EM2dHPMtX+b9ewPjD9srbm2F/5wqocbVtC9V/z
         ROiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791571; x=1797396371;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/wsaPHDF/7PavrJphR5iwjaavOGiSMhia7YfNvfJIY=;
        b=myfkIlMu7etwXH/UoAU/NSiviZWSCqSpEdlCEurPz3KsKPxoSfUm+lWIuu/gRbx9FA
         ukHRWBHOVGQIo9yoyyjPsvHBzRPc7C69DtsEJWFY9kPnlMi2yi7ObMEtpPujWizsmKDO
         goOr1WD9FG1CTx96HVqAY33Una8ZfBQg/vJDQJCVLtvMDSP2carvpETGToFXuc79StiI
         gx1m58LC+HWyg9WB23G0QJ3RUUDsfiYcc+Z9CPm/eR/NmotvaoyewI5p22Vo6b9/fuU5
         RtXpPDSd3if2nAhjlpfbzsAbOW9MrDPLVKgrDU5OZNuUL/MJuUrl/zJm5dPlIL2Y0eYO
         YSgw==
X-Forwarded-Encrypted: i=1; AL+hErEWQ85hd/iKGcSUFc/xlZ9lBn9DBr4RtPSVkobnV2ZvdQWRNP5VTdNeKaA5mGYAQFuZQT4b2KOEVQ==@kvack.org
X-Gm-Message-State: APuU4Z+CdRlRXAhJOQVs/V8MFVkPFm2W3174cxIXxvnNsI+1p9D/bG25
	banGIyhOdujoDPT1XRel69qGWLpWYOXsslJqsrzbGh8plCmvP/gF3z8I5bgLTH6WQt+ECgZnalx
	MMZXY+pflPdxYlA==
X-Received: from ilkk6.prod.google.com ([2002:a05:6e02:5e86:b0:54f:a51f:b37e])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1984:b0:4c4:d8a0:2773 with SMTP id 5614622812f47-57f93de89d1mr1400630b6e.32.1796791571049;
 Tue, 08 Dec 2026 20:46:11 -0800 (PST)
Date: Tue, 08 Dec 2026 20:45:42 -0800
In-Reply-To: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791557; l=1454;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=nnkLFnhs85bBZ8g4SoiH6mbgIqe1dns/kX5y3bBrPYo=; b=AbZuwbhwWINkb4UVRJjdq1HK+7KMWZrBU86xYVATHFJialhOKcV4DRFXZrX+c64lGibYqPofe
 rJ0PrH6C46HCUdkjYzly7joDMsRsjq8AdheNrGracul+TjTlhIwgatL
X-Mailer: b4 0.14.3
Message-ID: <20261208-fix-kswapd-v1-3-21028518d649@google.com>
Subject: [PATCH 3/3] mm: always clear kswapd hopeless when above wmark
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 287D04000A
X-Rspam-User:
X-Stat-Signature: 3mh6ny3p4wbxu4grm45xngp6w85hwe9o
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796791572-827841
X-HE-Meta: U2FsdGVkX1/7lHCPMnhjGgiqmS2mHpZrW3tLloAtVzUXXVnIaadN0pUxNJ+02//MtdWVTnJDXeKDN9U0y+frBfGPX8eC8llP4yVybPrsT9gAmEVJLxgSrsuAUA04/Pv3Co9oKtKCrEJ4pj/7UkVOTC7jYgW9CTcCF6IMw0ftD0lPjcnoPpVAQSAosFvzswD6/6DM00g6LgXyAhKiDO0XtEDnjQkMD3hwF06GnDkOl0AwGZR7ph+C+pYiUYfmKhCd0/FqYA60bBgd0zWIA6xKTbNjmOL5H4G3MpRsOi3RuDyCW06BVN7TRXTZvZx+NfM3gz8C0glY4CqjN6TOe//5CBraBqtYk9HMx4KVIMjhU0uh50pJffTfSmQNzPeUaxjXxiqTL87VWSDhcujfQ1xfKHgVXAq0t4Cs+Gsu/x3BXW02w5wKQ4QV0jW9UkMuibJDwpsy7oeP42q0CwTm1kMnT9k/KZs2GZ1uh89CSK1jYzvDcJUto/T/VEMhChfHTlxEkv8dB34QBzdsRggmiGqz1cYuA9zBN8MFgRJJjfUTHoFqY4F4JbacR9A1eYB4itoyKnZJd2iUcQ5nhl/082ZCIMF5nZv1ZS0DwprM4nyRYejBW7hx0bTKohTQrw/iOIxrTV/JkIRa3y7EA2icA+efwBy8qpjmPtjAk6a4W8UZK1V0j1tY5reAUN0upblXsVi9tdxdF3Hg5kY8Zx3sL/h500Zm13PO8isAiDkVGCdQnyW8hxOH8KkCQA2q6/NFc1efMsUBGbW4BoT7m11WjYs6ZwkILdL9nkhRVd+pFpeKPr2L3jxRIooafSrJMQjYcP47mqk3xNIyPs7pjebsL+vniYioR18o1yoZUTk9UVW4CNeVv9n4tPbcoIH8C1WNbSnly5A0sdCTeDfUUPWqZBG64ZeXI76kTd/mM6c7u0LRcR2tk7C94bnFfZA72dkLAUzvPJwWT82Ji4ENYKrGXqo
 x8dmmQ8n
 Pt6z4ZsIRPOVw8mJvgHIEvzO8v5MgWxWN/jfO+4rgTXGicnxjla8PiUaSjbinrHJTozAFHumZyqX9lvt6fQRprWGX/xTQN/k4aIzHuTmkLhq52or+Ch950xoSS9zj0R0i/Amu6GHKDaMPieRtRMwM6cxemwL3KA0KQt7376hiNfhOqEAMSAL/KJWA5O8vPnU8Xc64hUWsiTfgaprRGLX/Xa1rO7TVQJleVO4Z/CZnun1WaR1cX3/iIJ/zSXvy4d3vNGmS4Fqf2DrKkJx+mv7vO55Pc3aKNo5YsBR9rJiyAPR1TujxTbjCrg4Xbrpc7ABanORS3ngfbAlu5XPWAdcMPQY7hmdvp6mOtXr+OclGRFbSkVukgmcvdkQYBlHFPmHIm0S7dztpdlwexR0I9uVEqQHmM78ZO50qE3wjmWfUTKSLIkkfByATMZcMVlXFxIYwEofXQ3ptY5hUVG7+eLCiivp4hMDIbW2+9XzhDktmUyO/Js0eGHRQF+MIoM53736oy89mVI6rtT3KpplRr2waX2oineXaV06tbau+ZKOheYf1ZNJILZFuZD3Vp4Fosf/nfd4KlnjawpsHOi2fwacCpEpYVa/yZqmeZS7uWn1esS2Wy3h/KD2XfXfsbMm3+FrbnG4zh4uszAy4VaSUIQBtJsSTA7J7LvvrC1gMxA2wOjW86gVzbsJvLsko8zT5xGqfqCMJsKwKfSbKgjyMmB5OL0SDOprXuuFxqQ6HMY8ettZYJkOhOfWpwphRPcyaXDCACkd+f++MOUkiA6Rbd9f/1DqsKXT+WEURK8OQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When freeing memory pushes a zone above the high watermark, always
clear kswapd hopeless state (instead of only doing the clear on
multi-node systems). This allows kswapd to wake up immediately the next
time the low wmark is breached, instead of needing to wait until the min
wmark is hit.

Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/page_alloc.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..f4f6658d4e67 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2938,14 +2938,11 @@ static bool free_frozen_page_commit(struct zone *zone,
 		clear_bit(ZONE_BELOW_HIGH, &zone->flags);
 
 		/*
-		 * Assume that memory pressure on this node is gone and may be
-		 * in a reclaimable state. If a memory fallback node exists,
-		 * direct reclaim may not have been triggered, causing a
-		 * 'hopeless node' to stay in that state for a while.  Let
-		 * kswapd work again by resetting kswapd_failures.
+		 * Assume that memory pressure is gone and this node may be in
+		 * a reclaimable state. Let kswapd start the next time we fall
+		 * below the low wmark by resetting kswapd_failures.
 		 */
-		if (kswapd_test_hopeless(pgdat) &&
-		    num_node_state(N_MEMORY) > 1)
+		if (kswapd_test_hopeless(pgdat))
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
 	return ret;

-- 
2.56.1.987.g2ec0ab4260-goog


