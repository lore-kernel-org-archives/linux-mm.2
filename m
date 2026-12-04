Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9831606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2xakYE2
Received: by kanga.kvack.org (Postfix)
	id 86C8B6B05B5; Thu,  3 Dec 2026 20:56:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8436B6B05B6; Thu,  3 Dec 2026 20:56:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 733756B05B7; Thu,  3 Dec 2026 20:56:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 48A2F6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:56:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 287A6A7493
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:39 +0000 (UTC)
X-FDA: 85504636518.22.D91292F
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6A61540004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:56:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N2xakYE2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 30x0SawYKCLYoqnajXckkcha.Ykihejqt-iigrWYg.knc@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=30x0SawYKCLYoqnajXckkcha.Ykihejqt-iigrWYg.knc@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349397;
	b=omL7Rw1WD/mKi1uRC9ijvM71S/sjCGXNFNWqksypvaWyT+tNZkUL9s4gwWzX/DAaiIXf87
	eNooFmtKKVllevawG95IiR96bG52G+4BohYAijjddu7hQpeoeaR30mpffKPqMEFP4GJl6Y
	nTB0B9tr0GO+H4c/Py1JXXXzFYw0y2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349397;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=If4EYUHE6q6kgCk7kEs+fZYQnQSKCzOIA+bSRLgKgcE=;
	b=7IPVgKZgePv/s9OpynMyG+khOTBcuP0sk9zdimZ9c85wPHfG9UNiNliRHU1Pc4867V/HxA
	bbHwtsilSGGWqxn6loHA3A4owqgsV9T2x7CeIN1aR+23C9SOjxXrLQVItIXVeQwMnGcA7w
	WQLc42Ifj154F829gecK7yY5unPJEEk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N2xakYE2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 30x0SawYKCLYoqnajXckkcha.Ykihejqt-iigrWYg.knc@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=30x0SawYKCLYoqnajXckkcha.Ykihejqt-iigrWYg.knc@flex--surenb.bounces.google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so282416c88.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 17:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796349396; x=1796954196; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=If4EYUHE6q6kgCk7kEs+fZYQnQSKCzOIA+bSRLgKgcE=;
        b=N2xakYE2LXJJATvNLsggW95iUW7EWfRQYfaJAZhmGDz1QVmytPwBrZIi2+aD5UNbbQ
         p6/ISMnYxiIaxI1eSPP+zZPKSe0st8uHfZyov6x7S3MpTtYbVhomoeus2FQfD7UfQvX+
         2hc+1yMvkTT9wHEwK6W04/9Gc4OiTuZzaixefRh+Bys1B45S1FS96rvdZDbXCvaEfd0a
         GLdIQ4WkF36ANRbI2VKWspD3QX3HcGiiTrHaK/FaZbV/unaMajpSeAueUxIDOgAyDeR2
         /qjFt9u2/shiruhqUBoxIQmniiSpYQNWr4QR0ZHXR6wh1ZfmLgio4anf0XEEjn2EaR0V
         z65w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349396; x=1796954196;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=If4EYUHE6q6kgCk7kEs+fZYQnQSKCzOIA+bSRLgKgcE=;
        b=pbNo2NJ2X4hH8KRnPpgYhvUAs2ayBEMwa00QcP+5niGw+8NzrYQo3jF8HlJ7rloJPQ
         bJvnrNz7D+dUtyE1miigk49rtUT/X7zGz3vqkSnFuQmsQYgEQJUpjwBMkWIgwI07iU1g
         svtMlcuocd6E/zfol8T4oVJu3vKee6LwjRBjrvUe/MTi/ImUCAu1P62zHI76qXW34l5Q
         yCMszWRohTa+pJcNUsspQLfb/Z4SzKHNHg3SGq6Bn35Pn9UcuLCPf9HKt27xVe/OlVt2
         CM9BD5bNDhsLUtUAOyWmQVAFz8wMvU5A6LUn5ntFO0R+ZoLXUs2NiMYJO1YG5k5buCiM
         zfsA==
X-Forwarded-Encrypted: i=1; AL+hErFNeYZpfFlMjvyv9I8uqQAKSlbpuSikzAsatZGxRebwvjHJ6EiQkWyOOzwt42GaMb65Fw2ZN1o5Iw==@kvack.org
X-Gm-Message-State: APuU4Z9j6dyJDLxCBbpl5+kpQALDojbv46JEGFvdf5Vv3Kz/hMQRXTnZ
	68Q9XSNVmIb3HId/V7li6zheSoVueY7bw2SnO1dEjRcIa4kj6wU+dzpjZBW1xOKDqbheHAefuze
	jSo+FFg==
X-Received: from dlgo29-n2.prod.google.com ([2002:a05:7022:b1dd:20b0:195:d59a:94bc])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2610:b0:1b5:1005:682b
 with SMTP id a92af1059eb24-1b5d710671dmr584195c88.7.1796349395774; Thu, 03
 Dec 2026 17:56:35 -0800 (PST)
Date: Thu,  3 Dec 2026 17:56:28 -0800
In-Reply-To: <20261204015630.4095988-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204015630.4095988-2-surenb@google.com>
Subject: [PATCH 1/3] alloc_tag: preserve the error when reserving a module tag
 area fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6A61540004
X-Stat-Signature: fth4qajoxfofqzmqtfepuujwbnt1qqkc
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796349397-820528
X-HE-Meta: U2FsdGVkX19m6x3B72JQbB6/4uHKPucYSWFLcS8uH+rIT4rmJvx1cD8/a0uRQTGfWxSlAQSRf6ju54p4dTjJIOQYEyDaNLM65ODi+TWZDRL83deXUSD8HXJFD/B5A4ku4bqKOlgbpWp7i1YcGFQ98U0I+x321gqPFpFtknpvrXxNsHqd1nPm4zbWO5WmrN3mbPL47DIJbMP26WkL35kzzX1LBzFJtite2VlfBBEEikKTCzIxO9hsDbsIVN19v0ijNg/U+dLWNmFoanZkWiZXn1X46IV0UB4yp1csA5q2Dm1dG9VyhaXGO52QBQUq/DBzsXuWHK8qUYNH3EckSy7dTr/0LGG3OozldctikDk/Su7RYeqFOoOJG8U2kn8ax4v4IK6c1zfHQvAXutDHQG4KLcthZRIxpxUfZkc93ON7uET+m0CPRKcqPdliKbydNPHgci3FADQroEj2MxEq7dhl7lsA9GHzMImS0azwJBe2ok0EAOC1j6itOWPSqw106TkRv1nRNdBSDyltZSxJytCeYrb6UHwTGfM6BIVDLxfeemX4hoH5njXvEVCcF76L/s5A8nrxNFJj3pThwgfr+OUkrlHTFo++rmYOuQsjpbJlGKvoRTC1pqtWKDrENkI1zSUALw8hAA3+1NUNqrJNBL4EJUu00JlZWeMLyW8gv53iEwPrWZpdHpJrBg07Qh7lKJmtgZBtTXGwDzNiA2JC+tNcDt95FWRBOPYaW42PJddAPnlVR1HYR4/6TjiCowlgkAgKmRWyLahr/UELatsIgm4nt702qh/hpmA5hnWeFZ7B1XzZqiNKjJTG+77xkhRjIXbVGXeeXUFccM42/8cwO6QqGwWeG06T+p9VQPNY5DtW3VTBhbTf8JauKUx0X2g9jCVwGuCIN3J19OWUoFS2/lxvBGEFkPee0WDEk6cxAUfLZnIUE/boe73vmMZPTkrB9oY3dhRLWih12d+7n1S1TUM
 qqmcl/CY
 lwEXrzcejuqaJhpX1A7aHZj3ZbPNMWXU2kTnz8lKOCQHrLb/2l2egFY8433p6InGw/0CZoOzyzpUOK4ATE82k1CfezSZ44MkEFU9pTghdSHVgfsAc4CLXdFRXnHxuNYztV1TLW4XIb2EqX/a5NEmS5H0D/d7CfubJNdWuBHGemYz4xnm+qnhomsZYtq0ESXdjtzCjxdnpyhbBq4kXFSWkSwaE7Un6F91RKuKvaZcQSihDo/mjVFUuHf8w7Dp09ZeS2kRooPWtDJmkWhKQ1BmNqLRlX3yl8tO2Guk2EWCcqwwRsMXuhERE9cib6xVF8ax1a66iAF03GRwmipGQ0cJMLbIkejWrBlNpsGCRulu1+Ot97VoFqEplNIhAmyhqRjWHuLGSf+ATLY6Snw6fLk4BwfR1PT5FVczWmONVGVxx5ykNCdRk/VKRCK4ON0cgzQejD+Tc2sqh3mEyhwXeOIQ3HBzbl6ZMeapovM9ccQjTWuKDkzg2crB2bvL4r2aKAOp97AflZa8ib2fHHiwoZdFEIiEczOVUO347aP8kWkTDq+oqIDhi7ZCXYOEUtnOKVLlcF7UAJERqFb0libSnd8MZkV7JrW+sBZX1uxXYMSmHlsjHPBuyIZxA76uluC065NLpH4qv7qduhMcOLF7wbjiafTyDhMKnA591nq/alZjeXfAm2jpsr11GkGBGiWRJprMHvhlJKGLmj2nL4qRlHKUgma+h4LoLPZgyDVTQMMoidSs/dgCravt0Buyrwz8PkPRXW0q0ga2wc6XjM4PtodAu3RymE/gloWaI4kCJXeZ66O0MYdmBL9v2pTXVCWPMbpLhW6uVsVFrRhH6oB8RlWD/7OyvVJrd+XE2mJzc4lKAOZVJMig=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/alloc_tag.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 18bec85b6220..b4e55bbf57f6 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
-- 
2.56.1.987.g2ec0ab4260-goog


