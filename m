Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9269760A2600
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rrrqfNTK
Received: by kanga.kvack.org (Postfix)
	id 2DBC16B0605; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B3BB6B0606; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C95A6B0607; Fri, 11 Dec 2026 11:39:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D7FD96B0605
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:00 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F2FE2140A86
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
X-FDA: 85532261598.03.AB24E6D
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf25.hostedemail.com (Postfix) with ESMTP id 05DBEA000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rrrqfNTK;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007138;
	b=z6a5CaNQSRSZUXHY7LB7xCFgm5uRHhldJF/D25Y5BJJ7KjNw/xbxCbJwizpwQ+fr3coYId
	OTUlBqFg2n//+Lry1adYdx3OU7Q+gBrYH1y6wAhr9BAXt0Azl2eR1K5gaSB787B6R4MiCV
	4kxWZIyfxfOcHw12XxcfBz9YB+sfVfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
	b=dtDO5ETIxC14afoUeyz+J30Eoaj9EeYxLWcbLJdwmbzEDWZT1fXfT6drTVHVYfpxXYssaj
	idA691XXE7+1BvSaoqpj6aBUUhLmXpTQOo4athciUjNmgp3qzjNpi1ZPw87S0Yrml/nQ9P
	I6ov2H4/hb3M6lZEk3XKvpPR4QM5Vq8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rrrqfNTK;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e5a699464so13262991cf.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007137; x=1797611937; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=rrrqfNTKD/ENac5/am/WNQq5lv4ZCRt1AUdMaSDmJMtertEO90rshIDYrb9zumTb9l
         nBDMwLrGikNPruIjhYEe2DSjELYRMwer7C/WAGSE2hHejF6pWxjAC+2b7mG0VSa7r0ew
         yAref7IhsCWBspnHAlBfzaoHmR/7n6VC/cbzjhywA/T2//CI+gCtVjpqdBOSz9VUYgyd
         T4x831mP0PqogKp0kO/CXdnBqrwYqtK1VkSMFwP23jg86SA54z1MrnSAvkfkvLfmCKbe
         4VQt4qAMvGt9Y2SOBMkCT13XQr9RYXjAoS2ernLDnZ66ZbBZktmwCNnTlVzXsGy64HzK
         JgJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007137; x=1797611937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=O0tC4MseTI91hszY3O2ttopjPskCNjN1gl7xoNqtD3CLkMfy22diuH0/cZQDhiTee+
         lR1ZXKwYxKi6iccgfCEbKeO1UX3/v4I/Ny2cdDh9DdsnkjCM9vVota4YwaYHoF9YbhWj
         NaDfRZZrsJ37071Bvbt2yih4rGkvJucYhOWh+0SZZvoPArlq8zAAvuCAOwnpYUixy/11
         yrkNpzWItnOWr5V5hRsMDMqFW57xcByj7musSQS0UGI/jKEDcYMkObz/eifGHxdXlTcn
         EV8JYaTmgnCbxN14nO+i93/5meAK3LoZ9zqsVqUxWHjXhavUqmte6j+eCtHPMFJ7Lq2u
         4M+w==
X-Gm-Message-State: APuU4Z9dgR64ClaadMi0WUkTQdDrw/YGjGBqODEz2ZYcDo+dh0CdF6Ko
	BO/+qqSqWiZCTiXN76aofoDJuz+cjuHCosdqcmD5Zx4LQ03cq1bKoVlaeeMKYIrOHzk=
X-Gm-Gg: AZFdTZef1qOxWF4bLWPaUu+dwRrZSS49BPV1VcucRK2yl023UfCnv7nsn1tbYrdEpg8
	QxVLdS5kFzII7xx5PeXZfm2Re4BAa1NZJvVfs85M/FX8/+JR3AyyA/bBe02F1WjExahuFLNFwbe
	XfHN8+G164gLg2DifoS6mZvYklDHk9tcGisf6qiNVW91i7axMt0KPPBjJOJMrjGREvp/WGjccVf
	nz8KlumzcsI0jy22eVkDsFH9ZGUCF1Z7HWNrdWxkPRdtYtOL21kT3nLzWxfHx36LVASfjCM2KKG
	TfZ5Zg2zbG1muACJM2EtMTfCAvChFU2YnTgLE1PTKVmkM2n9z4gMQYmxox/GlQuHU0zhRBIiE4H
	7E+Ikyx9JzZlg3LXTV/2HjpXh60WtnySwbrgi/RROI+zP74VUie4JtEY01XhZO+2hEaVbUIrrGE
	GiiPNuiH809Vclau5+mXbJlmcX/HW67eV2YIDnLh9zCv/z/E8LB1YWftKX9LBDPwXNmXhi9ldX8
	f6WlCqQFpSwyRulN6tQh/hRiOPbzkGFVtqj7zCbItqwX4uPZdZquYFFxv2wPZJB1HWHwCWD+Sag
	KeTmSQQudCH37GwVO2bUQmvT5OclYrk5Y1GWVrbFdvXOHuCtp8V+qzVw3VeCXGguhvYoZHu1S3+
	AGHjKqrs=
X-Received: by 2002:a05:622a:a882:b0:536:e29:e774 with SMTP id d75a77b69052e-55e99175967mr55150951cf.77.1797007137075;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:37 -0500
Subject: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1305;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mcNydDhZuY+bCw+R8gNBTWWl1rIbv10mit8NuoWPwoQ=;
 b=bheZuX/Dje4IsMPOeDplgmKHdQZfQb0hxqp4Ts0Rhd5L5zEBGzu8Wx4aqR4Jswv6VdheVq7Tc
 u/r5ZuS4XIFBo5xF41o0seFuimZqOOGLh04cY5jVyZu+Dl949rcv9fh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Stat-Signature: 7ba5auinz1ji71udermuiuenkwj33n9i
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 05DBEA000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797007137-823564
X-HE-Meta: U2FsdGVkX1+sFVSQh/5xsNncMpysgPKkeNyB9VngYkVYWnEHnNVKs9/jJnQWW/4HLMts3ofLfUv6sqprCggnDBcux2mpvKcOlkCYImZ0L8TpRmkd8XdnjJKkhnLwcjZsRCiE3qLm/mRzcSlSKTJlhBB8kowWFcwqCPLlf35c7OJeSyo1s49atwJ7rCcwJaJmG2d3rae8WsRE1a/ZIRH0XOhXRx8rAXFaHJia5QFvN7+WpEsMYDeBraK0GZcgZATb5DSm8zCRscKb+chXAQamrxgecyHce1xiFoZa/V59FE06nn+wh+rf3wu2ENTdgc4muJ/InknJ2VwUn1lWfnoA1sb2cZs5f8u3bnvVlQyTZZ3EXyo+OyW+4rrDfYZemHdyh5bMvsxCPhonfptyRxLjGSlo53CVPpLtVSa6K7LHsPZUY7553LRbFSqtwOkp6Po5N2k0l/ikTC+nmkUZza7DKXHlIwdA+UXt+BR+QtQy0vKhaOZkxkG3dHcoaN7MKQkS366MU/fKO/SELI3Hux+pi/VbgJB737oYxqiNekpdCiTDIlOnEHYItmZ3wVddak5LZWBE4u5iLZrEt2i8D8GUPtkd9+4tzvvxTqG+vyDPgO5eUXYN6WEWP+jsBA0O4PsyIiDZTZvqSwB4LoZMPprToL2g7AU85mdDDadhBfxoH1vanb1dAdNIw7LgQsWye2Bwih488I/7FhEZtNGAX9g5xcIjQxGk3HdpnBf+M5JHx/ofe44+3Zsnsga+zkdLmdccuIV8o9i79TBTVaNG7g2SCXFqs9BW9DBbtxGFdUesfGCfyMmhxUut5FKN+B3IsVduIYlBGpLeJkUe1Hxz9Z6Pc3sjz9rB33tu02WAi6shbaLH++RjSu+eP/RmMak2Z9YMDipC0mk/ziVqzVlwChUtqEqJPJw5CW0foDpBvbcChbw39xhLAmHU7NKR4eGTvFZ+Hfdw/9ljOXfz7WQWqCz
 iQ+MHrEL
 QNTIYhU14pdRPLOZaT0ZtGroE217B2gPeY0TPj2hr/vZzFJmBeJiVRRUZZxqjh51lLzUDqGWLY4h7xQWTNRJxCDj8oM7SpOnqPbmO1mD3DpsLYAaZ/A97UowZLeYWoRDvLRlUubAmWpNKB+i+PfdlHSam1MI08AV2WDQ8D2iV8+PvtEhathDJ3i5z6EEvVt8sS/Vn8wlgYky0wafmj2mgPJFJiDiQH59c2dy93vI48jPrahqdzhlU9WQmv4KXElEdIHBrmp9hbGbfmJYLxMqGU6FsGkIcim2B6Zak6B3fnQOKhgBuGa/rBPc6t6+8eHqDr9H/vP57N5ImCJnasg+UEPeaGpZjCvhcKveF1dSO/PJMlyQQJh6Nk03ME3lzrRZYIouJRx44r0RI/Miq9wIfijmczTp4Vvs3LV7zy+Zr16CsxqqPmmnu0JJkykfHXifQ0mkJvwkhJiEPA3ksrcPvR5lB+haNOInVyKeXNv+QfHKf0zKfCqFSYSWd95M4Q+m3T2I7l43wU/bGyZTnCeqXPDSQDSbPyoLRwaRiilIIwOtVUW8wtf8ExF0qFhiD2JVbKTndbiHmZlkEXVJqd6iG+ohQRgORsE8BvsEUeUBESDUahBi8fGZPYrYuTvcOoCdLXLwbXswHA0urxiggS0fjl40rKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
padding beyond the requested size. On a 64-bit kernel, a compat call
with a 1056-bit zero mask ending at a guard page returns EFAULT because
it reads four bytes past the mask.

Validate only the significant bits in the last word. Keep the backwards
walk word-aligned so it also checks unsupported bits on small-node-limit
configurations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..3e751ebe1337 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1697,7 +1697,7 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 	 * starting at the end.
 	 */
 	while (maxnode > MAX_NUMNODES) {
-		unsigned long bits = min_t(unsigned long, maxnode, BITS_PER_LONG);
+		unsigned long bits = (maxnode - 1) % BITS_PER_LONG + 1;
 		unsigned long t;
 
 		if (get_bitmap(&t, &nmask[(maxnode - 1) / BITS_PER_LONG], bits))

-- 
2.56.1


