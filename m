Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C4C6606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r0yY5FtN
Received: by kanga.kvack.org (Postfix)
	id 1D0A06B05CE; Wed,  9 Dec 2026 04:26:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A7766B05CF; Wed,  9 Dec 2026 04:26:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 048B16B05D0; Wed,  9 Dec 2026 04:26:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D17F6B05CE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3C09F160327
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:58 +0000 (UTC)
X-FDA: 85523915316.30.8967974
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	by imf07.hostedemail.com (Postfix) with ESMTP id 59C6C4000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:56 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r0yY5FtN;
	spf=pass (imf07.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808416;
	b=yydg3jJDuyBUSp32cxMRXiOi4gAbbXT8LnXYIprp0plroKimgELHW/dOUaaBK4MzJuOjaR
	4hLAWcPeAQBCriXl8qlnbobSqFhf8MdHsOz2Nv63QoKhoNQYn/VWhCWBUmSwQyyiIlwI1/
	ymncuN1IiAbBS5cMf1Bdvn2QgCUDIa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bJj79qzQFjeS/9N5DuyeqPaGjle1ZrYIFsD9dUJnfRE=;
	b=36E+cWYWQvj2vBbsFw+vj8M5fuSlfMtxK+1yC74UMYflbAqycz/QvPZjyWdpsPWh9rv9rC
	L7l6aFWgtT+l5LL4gQAljAxaxgK/Uvk7gxiaduaVQlIS0gc+gogzRVt1qKo71MiD3XS4f+
	B1/5aLQbjhjbKCcQk0bz9Boh6f4CyrI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=r0yY5FtN;
	spf=pass (imf07.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=S4fNCEHpTdqOXwMJK5norWPfiibV7Vf4Dmd3rnvCYak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808415; v=1; x=1797413215;
 b=r0yY5FtNYLjYmlwvk2TqNj6qe/0Tywd6K0o3FK1kDnF1v4fMbtAQ5fYH+HB9W2WEqd+OO4A2
 tQa4oX29aevlWt6+YrUz0IjO5dJjjb6jk4MMq5BbUZ/K8+JCLjCHQZn0+MpTFnf+7WldLPClnT1
 xaHWyS/0lzdOxPHa7OrKVVjE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b9a1415714c51d3c;
	Wed, 09 Dec 2026 09:26:54 +0000
X-Mizu-Trace-ID: b9a1415714c51d3c
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:44 +0800
Subject: [PATCH v2 4/8] mm/vmalloc: simplify is_vn_id_valid predicate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-4-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 59C6C4000C
X-Stat-Signature: eryyckgbp3kg61umxtbcnb3zi3h8f1qi
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808416-316030
X-HE-Meta: U2FsdGVkX1/XTbaSVq2+NF9awLdGrIcnMy+Al0bve1PYA7HMbaug6LcsjzKnHsSPoGg9XJ7VNIJ4Ihzt0uMlA9H7M1PrAC7MXx31eMpCQez5Yn+UHdIZ+KGfo+x7WO27mYcJRFbBWaMfeH4zpjDiSJ2sl73f3ghPg292IMeaMzcuApQ6AhgNMHoIh70eg5+83B8H1Wxh74xLooOjSNLiAx1//fcUbAg7+h8x5ue5UCRDFEj+2JVfEi7DAocEr4GD/WiLIugXWtIe2aNCXcqeHsMy4xH3lxc7rlmQ5g9EawiHHOVUAkMnUoFSPF94wnp9LV/cEWm/11/3+ijgU6P0Tj28AD9KtuBmuU+Q+EP8VrSGIpJ2OyNtr8+75NJuDtm8owPxEg+xvmqvw1ONTbFtmyp55tLUQ0e4Nm8zzY/Hvql8B1iUDXO8EymeR8//sW8l/eweDkNKW2HKNk+DseAacCkBZkOUctN8SOMwftnIVyle4WmuJciGLQ4iJW83mC6+jCfue9Ko7Zm80/5RWjTTn3wXoOdihPNb0WBqOZsE/4YzJctA3ljQ7ViHlBIwIEBuBH1QJ7LydfWj5TXe7dy8BOm02HqToUwXqtITkKag6lKeKrXOE30pDLF0bhB6ZDu/4G6cBDVWPnwrfQdoKXsgKt9J/owXvPlhxO5DuWwVaVvbFQg+BMKrroCs3P2KiyynTjEBSa4RTLTejJ6gnP+mHVahYHV9rTH35ya2L2UeEzqdvUt8D/MZDHBNa9BePQhqKg/HVkIvqVRRJxE11s+clZhLwyK66kboxuGsIstbFB27emSLsFIbmLvOBpd7q0BtQdPmF1nKsNSW9Z/zYUCx7sN+wO2+jk6dvt/uyzFk6VaNG27sMXtXap/durq3csXbiUZEUfm2JoLlilwg1gY9ADue1ZLzazsnLztuCYj/xPXc/smoQ9VoEvY1i5A907f5dZfTqxc0dDBDbH/Oubp
 gEw6ATmd
 IdbS52Y3TOLAYDEDOkGV4A4HCAm2/vsRbRXPPPt5ETMQaXQS+mVO838dIQ2N2uo5oX7san7fxzSqKc8t/5OlT621WTHQ25oTdbEPljPPG90Re3YwTdUcZR1x7VWRx+itDiIeRg/G0R0ZL3TglUMMPFKFCWT+cCXlqNOQx8vT6meedA+j7nSBzgaaC4/PW5FJdbneGCc0pEe+r91SNWri3oRPqxWWyGpr8sm4f42kurXMYbpL6mDvDZMjWepIDPit0Xy8pakfN6VgWtyWs81eB80bk+tlex9hgP2s+xVhSryn+Pe9aqOqz9jwX1UKxAArsqpG9idaBntmc00VdTRQb6+5ZTv15Z4IaPA1yg+0/MIWr/+AQ/FnpMXKkTqE3u+jxKTA9H8eD+ELUotT+Y++opb8q7fpxX1RlbKNvTwpm8ur9dZzn5y+uAmq3+BWgc8L87oiUNfVrjlc/6pOgGAOUegnsUIhQQzidC3VJtaO9FbmP8aKwHgTQRYYgvQGHFk5NIlcwIPzL57G0LOI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Collapse the if/return pattern into a direct boolean expression.
No functional change.

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 715752f051bf..6a9418909365 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -1100,10 +1100,7 @@ decode_vn_id(unsigned int val)
 static bool
 is_vn_id_valid(unsigned int node_id)
 {
-	if (node_id < nr_vmap_nodes)
-		return true;
-
-	return false;
+	return node_id < nr_vmap_nodes;
 }
 
 static __always_inline unsigned long

-- 
2.25.1


