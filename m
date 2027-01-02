Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E3C2606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsKQ+pb0
Received: by kanga.kvack.org (Postfix)
	id 670076B05B4; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 582D26B05B2; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44BB56B05B3; Sat,  2 Jan 2027 06:37:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F36756B05B1
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:37:03 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CF16580591
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:02 +0000 (UTC)
X-FDA: 85611334284.03.CEAD3F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id B3A00180006
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:00 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bsKQ+pb0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798889820;
	b=qSZpwyrM2zoBQPKoZzWknofE6XywYN5pSdq6KTPq3yA/G6b9xDuRYQvuWzpjhWfOXO0mn3
	SrZCfJ012s+i7xgYswE23oXHJq19CNHhJVpq+ZBOzI0yOsK0i1zIqEnYOS2E9dk9d6PEIz
	AFyXu7dQxEaRj2sDl7g4H8oMp736iLQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798889820;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZweTQQWcVdBCfg6RDv536FP5/geA+SEU4xTR2ALiYBo=;
	b=BNhhbD/S0SaSWirdQcMHeb1sd0NN0O+MmQyU05TGjWygyTp7HALUJNdJrjKahW3BPjjQwt
	GKlGzmmtKJ//K1lmkIk8uYcsQOdjd5l0PsuYdK8D3qTmHPC07p2SJ3V7rtubOX2IXQXKE2
	xgupVeuMM0XhaWHFDaz+bFg2f45eodo=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bsKQ+pb0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF1FC411FE;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798889819;
	b=mr/3bgo3u+SCbF17UjklFRblpdogyA7n38HcCyo3JwUDVd0b3uTKj/lIN805nIIWV0fK
	 K1+Ww2peZtfmjqFpXWG1h8baTCv0OxkJfkM0jze6vpA8fIMpZaqrODfNAj1NnYw9csBRW
	 yiO5FACBvXpjcnBn88ODi51ArTRSyG38L1L/VLprgBucB43DvV3zPtBAlqjQ//zTiPu4k
	 TNEEIfEaLYADePvnjWZtO7v8ygyV68lRkrlPS9doHHVkQQMotYWVhn0STyfvOPCyLO7er
	 pP+essWzx4QimwkkzfxTGPyABBqebbSARAjkFx1SClcfobb6jhlgLpybZP/n7Ei6reQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889819;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZweTQQWcVdBCfg6RDv536FP5/geA+SEU4xTR2ALiYBo=;
	b=EaUykuNuR4xvMg0ssOMKusD5QHOc+ARfWvl8jcI+ynsa+4KQoNQmXb12QHyZm4KlURWy
	 L/MM0E90QpHnU8nAwewlcZNG18FbburAaLj/LbCcU9Szbyf4V86Q1C3XfvFfkZuqF6IDQ
	 38RGlj0+kgyLaalrK7eqSd1ZuYYCuYLSBqYKnBGrn3dBBZdH4k9QSjOI87ACZ/gWEPkLc
	 jYoWER2uZ24hEM0oF6lZkwefjeqdaDCOALxay8hfKuHMz2FhTND7KUNUOmzIfTo9V66Nc
	 QSpmYHPnJJtivTDxuEbXg8/bu3jkXIONBAa9vAuG2jsKHOJ4QoESCBwCftspfd7NLBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E9F21F000C4;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889819;
	bh=ZweTQQWcVdBCfg6RDv536FP5/geA+SEU4xTR2ALiYBo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bsKQ+pb0Tg9tyRJFGU6CdgrQo/a8WoF0QkqpiMM/jL3pczO4jzdrSJLCrnF/AOMlZ
	 MIj8dAG2xMAoxY1p9Rh3XJiO0eA3apmHOzS/S6gtilOhPlAdUGwvSRtzJZksgbo5nw
	 W3ypQU+nuKKoV7tPWKNsnEVz2fnUX5idX9eAj81Su9y7VQqKG831u/xa+kdwh6ED0l
	 WJLDP5TAqvPfaiubSxieSM3B600A2cHck1IYLSnqsCbcML9wPFHiSK70eCQqqcWRYE
	 ZX6X9VXTBx8ySntQMtkNshMkBMhQYz9AaYzgR499gW/xiUXK73GBfyGGBECl7R4tYe
	 oxFR8eBvhVXaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1E7759553;
	Sat,  2 Jan 2027 11:36:58 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:36:58 +0300
Subject: [PATCH RESEND 2/4] tools/mm/page_owner_sort: use memmove() to
 strip the timestamp
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-page-owner-sort-fixes-v1-2-ba4f7c687623@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
 david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
 ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
 audra@redhat.com, caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, 
 Emir Faruk Topal <topalemirfaruk1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798889817; l=1401;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=uCesDfwdnL/vjqvc9TFJcCuB7OhtA8UmTuNHHhbTK2w=;
 b=gTCqj+Z69k4FiDRBRd4flObmvP0UoFybeVL3gm1wsww+0yV9368NC+N6+8qOIFt8QdrJk23B0
 UNNyD5Liw28BklQYwi3F7IjubmSI7Bpz7PoZi8Qp7TZVQVdGIMb0Jjf
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1xar9qimh8ipufqur59wmgz3boxaprzt
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B3A00180006
X-HE-Tag: 1798889820-68681
X-HE-Meta: U2FsdGVkX1+po4cmDvudgcT0fq+iwITXmp+aK/1l8oSly833evtTKyF5bdsoTv+oJ9s0mX8+FRs99V7dkvqQwIw7sZHBUQ8eafE5F8E/ShiEtym6/jVglaghxGBg9BQuwu8HSOmWtVSRhI8qFFB7oAqN/sFXoHa8fMdCga1gJe2xdFuGKB2OCcl4Xpjpq6LY2RgYC2pAbMO7sLp5vovv2xaS8JdoWV5zdE4q/S3tCceDf9FOIe0JgRwNOOu+sQTKCfDg+a3IbuzAE32JfM8aBSJCnc/cdsJ9fgHdqiUKMO2c7GfFPr1r1KpckCW5AM3mnjNACNybaxEABFc5HBxUtc3HZeQacEqJe4jf6e7KjIkf8Hsxk/ONDB7NhTj5qsJIgFmmkLiWpgckbiOuMi+cgUiv7fWN3f9zLcWCYnBRCXwhdAP/qhnlpBRi72B1k2pTAaBXNAH6KC6wQIJHNpGpIqLUxLrqmmBvUYwGfkLn0doghZNCRWUvy056uG95neE20K8r6naVD1XWrDgDn/jp1ODBWPfAA7hXZ3A1tEJnfn6FSLrSUvpf6YqBFMg9snHsusGwQawIozhvurmJD77zeBGQtY3jr0A21YBtXjnv3lVwVTzKOJsLKDxS3+/bYk2JnXm/SgU7Dqp+fEMAYzG/JJcc4me4JZGn2knB1+W1vR6Of3YUQnTGV6ckgoEF6e6arf2SQ5XQ1qUvgRz/yQPyxpozNglJLoTRNRWO5ymoqNO6bfegYC62zbyowaPa/gsgmDgdTWC5SqiYWzjHuPSp17ssRMI//IjlG7nExN2g0gNfu35Ol0VEvr2jilyKYoKFAHgtu4Ry89r73hDxBXKEoAkILlII1EWolVch12m+xyxk4di3y2YyLlHFBTs4Z2earvIBplA8ntQTd/ZpM593EHEKqD6lqIwWZ98lUBKGd/o1LKHP5puWq+xs5b7m3Njgls795HuYhLZpm3r6rlQ
 yQ1ZxrlP
 Jq0QoiP1/kZNZR9j0NPGWT1n/fJ2So2EPU15HZpcbJ/LWKpEhB9HAbn0g5yvRSMnruGg1suBZMplbQYxrWmS+NjDUru/nxVkFH92Q3R1rO/J2zkzZdJPVgCCF2s9D95zwDPn2wfVRJK6Yh0SKOdzmVtbrGznXw0lmusnLXcKOs4hGqvHRJAB6ZFfS9TvmUFwZTVc35PY+ltli0Vw6ixs0t1CWxCAFitpRr9x3a2gaZh6cqquZshxm9skgQq3G2pHJZUleyRX4dulq2Bs2gjCESi6FeD8JAbIQ4oj73uMg4eAANnIW2u40fRIeig+S7HB0PjnMDTSwPRA0+uPe9CGXF4dd9OQhAzMGGL0gOOR2cdEW5IaVdXLNqiW5uqxq5Z6fJGBtiXxneyBqK73siL/epPy3Q+OSJ3dL/8HodwkKIEn0qGcYQfwY82wkIc4ae7K0/6BIGz9Otc65RlxhoRiG+vUihx7Vd1SFCIkKStvCHv1SmDZSKRUS3mijjZRPIpxeqhCcApaPnIhamyx3Rb0C6f+pTYICZTduziJDf+1lk36eFT8hR7gHqJNpHi1BmSCgNq66H6gm1tpzM8B/1YJrvSGU3fsv6jWnPouS9hzH+fDG7/67Fmi9p5dt0mLr+ZIDiC6UQyDuhf4m61YBouR0p4Hyt2rogDtX9AMg1Sy2NkCl949QYYWFH2p+xxYGksxxYFKdU7I6jPMxCuC94O/3x1T/RuoJvJyL4VfXrbrSWHk7VW+412W/Wb30nSAkPYTtR1CmuZa+fpw3pmXvD3GBCBr9gdqwnWQCK1g9fnu92SNqs6q4O+SnkvKTlW/LbMjpt4UsQUxqctGCdAhhTxxmTc/t8UNbkOEUv17Vu32idMOlxQYAHJAJ1x6SIgEydi+flYNTLUPfe74Db8H5BerbEE2jTNnd3kBBr88oEE30mPSE7g5jlB6Ighc5UoMimvW4Gd1P8EWFfR3UfTI2OPKAtoj5OS3i
 a08mdRH+
 +xxuw/fwnxEV7TIaI5Z96yR8qefCtFZsJ60r/cWKjRoGJwmU2TWzgdiFCz9SLxm/C7NNZ+zJ7KCw7qEiljEs6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

remove_pattern() deletes the matched timestamp by copying the rest of
the record over it.  The source and destination overlap, so memcpy() is
undefined for this operation.

The overlap is hidden until the record is NUL-terminated before
remove_pattern() is called.  Once that is fixed, AddressSanitizer
reports it on ordinary input:

  ERROR: AddressSanitizer: memcpy-param-overlap: memory ranges
  [0x...19ab,0x...1a2d) and [0x...19b4, 0x...1a36) overlap
      #0 in memcpy
      #1 in remove_pattern tools/mm/page_owner_sort.c:255
      #2 in add_list tools/mm/page_owner_sort.c:598

Use memmove(), which is defined for overlapping regions.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct collation")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 tools/mm/page_owner_sort.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index ff64315d03..81ec8192ca 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -252,7 +252,7 @@ static int remove_pattern(regex_t *pattern, char *buf, int len)
 	if (err != 0 || pmatch[1].rm_so == -1)
 		return len;
 
-	memcpy(buf + pmatch[1].rm_so,
+	memmove(buf + pmatch[1].rm_so,
 		buf + pmatch[1].rm_eo, len - pmatch[1].rm_eo);
 
 	return len - (pmatch[1].rm_eo - pmatch[1].rm_so);

-- 
2.47.3



