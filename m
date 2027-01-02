Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2DE6606A683
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDh19o64
Received: by kanga.kvack.org (Postfix)
	id F0E3E6B05BB; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBE026B05BE; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD3746B05BF; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9ABB66B05BB
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 262C11403B4
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:32 +0000 (UTC)
X-FDA: 85611355704.05.EABE1A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id F1E0D1A0014
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YDh19o64;
	spf=pass (imf19.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798890330;
	b=KWUaSv9Df024drIDehV7VAja3JHvCBhkYnVBbBJJosisVdFRJu0E1OU4cwo5BggehSEjFo
	gXdnWsD42q90jHVbIe8XF95+cy3gGRYz3yF5Ay7QgLMyk6u2sSL2XqeqQ/lN1fmzNiLAod
	jn1e0Y2+BvW/xWTqRQ8nt30V5x2x5fg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798890330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z2vzO3NRVml4AJg5ofzaJXbysqjuu3M6GzicJD/L7ZU=;
	b=Ov/h162uKNEqjFOQRk3QV8Qyr2K69LSFqR0PIXAyKQg5cwB2eHLl+XeB07hxUqG5DKFiQs
	MDXpgUusxxt6bJgZbmCuVDLIzSKE5Cx7GoYt68soyOWAb6GemHPlbyDBAq2TK3q2DO4KRi
	VuwNTkHasc5nsggAFHNFMVJZtsPZjH4=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YDh19o64;
	spf=pass (imf19.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57A67400D8;
	Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890329;
	b=vD5VRwZnjn3ZuGByRKjPfImOiHUaLTaraK3PDA8hxThX+SDXFQL6x7S11AB10zoQq09M
	 Md1dtVs73fj58DdbQEoea2zoFrwZljQaP2EfcnwqVuqeRol7YuwXg4HBm249cFwpeGUVI
	 INRcODfICIytgMsiz6poByAf0S89Z8qD/vcv/NGlt9bocvJmwn/BvvpedZP14c9afH+Gh
	 DFLXL9X5yYFzvsmHfGTizRxmz5oS+8EHZEw6//RQ0rK4f06OoaJqvX/MpojdKTLLpR07G
	 fDGYSGYR7ayL73clWNZm9Ae8XG+X3Mm9lhZJYjiTm/IdZqo8sU5dIf5kL0sBFieptBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890329;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=z2vzO3NRVml4AJg5ofzaJXbysqjuu3M6GzicJD/L7ZU=;
	b=mPB//hctKMx6eEj8jRd4+5bXOKVLGTimomnbIEd+oL+lt5DjbNQh/r8vCZzSCrVyeJKj
	 cBmpdjnVvfJ3L6tWUhCwJtv1ei9jFJQ2BizTQAUEEn6QGF71jp6ZczLs8aWs//YF92ymQ
	 Hi0Q0aLajXUnwswCcdIVD70p2EMDsJAOCqzVpp++x++N4NhE9UjV0d1ELFF9FhYJDyFET
	 J+aCCHHEvnKrMX0842yxBZCQ99gENcTN64ikji+N7Pi7iPkFA3V3UY3ZABuOcnYkB10b9
	 Zge7ID2cDgYTY6CI/zuFEWNWNLXOqB78J6kNThCSn+YedKGPC04vnCH9Q62c5pxRKGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C603A1F000E6;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890329;
	bh=z2vzO3NRVml4AJg5ofzaJXbysqjuu3M6GzicJD/L7ZU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YDh19o64lNzTERCRs6LOTxUOcxwED6lAJrWFSIWn5qjAtwo9XBz3YsptX1hvoko+9
	 hJz6Uy6AgfsyXp81Zk1I7C9oQ8phmbaHv5At95RuUO/zqPtOeLhorRoRNVD3h1AOhh
	 30RVKuaw9H+c2nZtk6rD2kuNAZaeCVCCpemg3LGiETP3AArEJhjZOxAENpdFOcFJjE
	 kp68m7qTrbTmpNPAM6u46TaPKIDEN/rZARTaDeyonVFR1mgY18GlrgR25OGKKbv9Hv
	 KKIXwSMhZEQdJ0aJTG4lGCZp81JFscA2G2UWi+/iPV83R++wXF4BqLeULz+0mhHCXr
	 Cr2EwNUy6YGXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A35E59574;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:30 +0300
Subject: [PATCH v2 4/4] tools/mm/page_owner_sort: reset the PFN line before
 reading each record
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-b4-page-owner-sort-fixes-v2-4-98ae62354c64@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
To: vbabka@kernel.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
 david@kernel.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com, 
 topalemirfaruk1@gmail.com, ziy@nvidia.com, surenb@google.com, 
 mhocko@suse.com, brendan.jackman@linux.dev, liam@infradead.org, 
 rppt@kernel.org, aquini@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890327; l=1465;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=wNSMueWEV3t5aT8AnreMYdbhe9qywMip256Bv0fY8qs=;
 b=UfgUNWcuj3H7JcIv/BpSA9RyQrky+8xC2UYFZ3fMKaLbpFFd/ZJeqEg6Vbox04Oz0YHJr5CXx
 3Dve0NVUcEgCOZf4p0KLhsOWb2B8diskAwkmZtgp7RNs07/C2bST7hH
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Stat-Signature: fpwg7eycc6o3gudx6ekq8sjs7f3m3za6
X-Rspam-User:
X-Rspamd-Queue-Id: F1E0D1A0014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798890329-168619
X-HE-Meta: U2FsdGVkX18tH082ljlR1HMAdYHWTxLGKTNbqlxb66kdWsrfmI2ydLGaqRdhpAdNss8tsaHRM6LZ+svduj/5R69Lpa+UAqkxC1V6EJKc1o17n2JDp/YZsFiUw1PfzXtHTedMuuQC4H8XbWLLawej3W/GQUBMY7UUP9t1DN1SwXWioz9zuyrMuS84edW91mNYVNGlBI3N/GGOM9GAXRTQe/JS+KaYtS/DcD2IX08/CCzfCTW93kWKNGcosoF1NidwOOPxSLXtLEKFWfuH/x7cUif2IZ1EfK9n02OSdAtmUj+KexSNkYDwHBDlddpymDnu1hYRlc8HRRRKAq6KEyMoagDMm/aX4THly7txIEqDpnb5T7QI1RCtp6xtsQSjyEcEJlwerQBy9CIKpKlwmOeiarx8nhMYg3027KArMSpAvb2oS2VejhAoxLTqqduXcWODDgWiYUspVWTUH0bDyoNRrE4LPPFWw9q83Aq+rAUjSkaBEA3rWipfMdIJ0Ohznqbdotq/ekQZ7OqZh+Mu6zF+0/IPhRVZtiksMHHhJUWWpA27f0pI8BXqIopCH8uH5qUiwdmkA9dyibrJ4hxJpGEj9rmCHpnBOzry89w52KRlsNptFYV4Xw0u5Rh1Z+XeHfkv8EzOWDXeebxtF1KOAV6p4VDPO4s2xXxp0Xnxq9O0wzQBIVBF+5I9BDS2HGf77+OPC1+Z6uNvwPyAGlgWkyVYU1/J3ltrluPRyLVQm1GD4SslhvGvyq/hTtImS/oGThszk9dt0T4MZcQq/fZYgSmhnrDMjLFleuvQmr4c9br8GMuZt+L7mYTgnEZtJ8LbBC7uXVVAJRPZ4bjvWygzQ38FVhQlKdeSFcNWmEFlmWCmprF0S+cXZXWJ16gMibQdxNcTjAZTcDvgQPeQA3SQoHfo9zlfx+iSjjCULDjWaaz5iJH8VdTt3XJkWo+PIcScubB/kjwg8dSzvjH+pOO6tl7
 yoNbGCza
 LbljWU7s1VaxPqSe3q1577V0AMgcYtFqumVU9Ql8g7UDpHZWioQKT4yfv1oKAI3FSb+WUApVcemDm+mB/VqwhGEyoIuiny7qNWM+7PX4BDXtXjjQ4ha2p6QkaX1J8nvzGDGVk9PWezfBENprsmpVTias3UgsmgVzN/HbxSDinpackJu1nPgM6t0KVeCJeNpOY+9WAMJZB33m2eBxCLpYnh1/P8HJRVUXH2Hr8Q1Bd4LLrQVGlmoYmgJL4INRGTmWToDYwXiNvin7PPswUuaKPuHB9ePnzsla2DLEv1GkpD0PpHE/wEdWmVVixnu2w4TBaWrl2tyXHklCvvK97UWSX//3q1wZuduregm4jvD1jhO9oMuEK4yJg5HK3JMTrhp+uuvKZlhOX8ZblvPbllKc7JI7R1DNnqTJJpz1vd0YVJkxsqQ1EPlJBdeDY3IQAtOSEdVRDTEv2bO99WhaX6S6gj8hRmR58oIYqU5gHJbfakZ/04/hLOXlbNGZgVTD29c1hS+jrTZ3SbBwXdc9Q7xwoDDjOpACroMnPobZrvXhobTIFS+y5H5Oahnb96C2JrUGU7E+G6nyKqRTUcNtZGZXdXwE3rIz/QivqOWIhajeLmnW+kaAXmDaGDYJMCv4pU9seLxAE+fIdIUJkex8Rw/9fF6BNZcXhWc80+DoAcZR44wVBhFPZ3fiMGJDrJ/0iYBcJmJ6pRv4If+9Y91z3w0dusFjTcPS9f5pXt93rr3zkdwcy5bxT3K3ioUsM7QnqM46WoNcynrQQR9kFPyvv7Tcn42q7fjEIiKxIye3WdptxjKGyuxJTqpL5AwuQjigjzulLOlhxqx1Tpi208tj8BB0HTq1IYYVLOrKPSG1VdB220HP1vdLIPT6PdW9DXPFhrlZTX54LRlY0uvK4vtzBIORyJkdJhsgAlYTZ94/NTezYaM07K4XAx4E1HU0eHtsCQb+A/jnDIZ2OYLYVuEXTBDdLJVrRHkrN
 Rfwrtcaz
 QlEH0hcjwAMF5WeOXQYvbGvVvBeuscRUIq9SrEtD4ADh13482GVJ6A9oRXqmbh/mE1MXE4wi+jK+T6v5/hyq8qoHljp20dOb7maU3o8BSFvZG+7Wtg65eg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <linuxgundem@protonmail.com>

read_block() copies a "PFN" line into ext_buf, and get_allocator() uses
that string to see whether the allocation came from CMA.  ext_buf is
allocated with malloc() and is not cleared when a record has no "PFN"
line.

The first such record therefore passes uninitialized heap memory to
get_allocator().  A later record without a "PFN" line reuses the "PFN"
line of an earlier record, so it can be labelled with the wrong
allocator.  For example, a record that follows a CMA record and has no
"PFN" line of its own is printed as "allocated by CMA" instead of
"allocated by OTHERS".

Clear ext_buf at the start of read_block(), so a record without a "PFN"
line is classified from an empty string.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
 tools/mm/page_owner_sort.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index a277c930ea..13aea2ccd5 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -123,6 +123,8 @@ int read_block(char *buf, char *ext_buf, int buf_size, FILE *fin)
 {
 	char *curr = buf, *const buf_end = buf + buf_size;
 
+	ext_buf[0] = '\0';
+
 	while (buf_end - curr > 1 && fgets(curr, buf_end - curr, fin)) {
 		if (*curr == '\n') { /* empty line */
 			return curr - buf;

-- 
2.47.3



