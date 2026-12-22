Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E39D606B391
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=muCEuBwH
Received: by kanga.kvack.org (Postfix)
	id C71DC6B05B1; Tue, 22 Dec 2026 11:11:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C214C6B05B2; Tue, 22 Dec 2026 11:11:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE9956B05B3; Tue, 22 Dec 2026 11:11:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D0AA6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5395B1C55FE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:10 +0000 (UTC)
X-FDA: 85572108300.19.5D13A21
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 37F1220017
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=muCEuBwH;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955868;
	b=rgM2TFbFh1s8fXDUmMgHFJo6nVWXqsLufFHTVW0EK4IGJT7EUhQ2X4lF54MKyLulWPGixq
	PPYeQ12/PftbLxlBRQ0LV4xEWxVBDI2cQyPJcT16ONjFtVTOwgHsrkj3arY26Tj6kXw/lc
	9lxCj+87FN4VLuX4EUarZHLgG5xide0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MWm65q5SS3dYVBOHsUTsEoZFd5YA5EYc4SW30pwERzU=;
	b=dM3KRlFI+7wwuv/M6/rhewDkr5CsA54zigRoJmWv8cZr6ULv4dfZvPuK1es3UDK0KZwe+g
	5VcCjsXHvjjZ0tKO/ndGPb/jCniu9g1lpSMUtR7c2kemMScz9wgHig5FJOsSJZklzaeN8s
	A7d1K8GYHk0PizcoO1B0iu/hZJkqUj0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=muCEuBwH;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7D6441576;
	Tue, 22 Dec 2026 08:11:04 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 935DA3F628;
	Tue, 22 Dec 2026 08:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955867; bh=lqdSKJWf91nG4V3k4jxtN5twn11Pp3B/XslNPx9aN1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=muCEuBwHHMPuTXmWZJGbVp/957YP2u0lBeapTd8eUrnJ/xSd/C/K24+Kz03YqTB78
	 Nd9LWmcQ9esAKpFbxMeujAxiPAgXhTlQJlTWHa3pjOe8lWbaCNzGXqUmh5qgu3QB75
	 KJXoP+/o7FXqrm+jCcRPhxP5+Xt+H6XEYDVrX2dY=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] mm: kmemleak: ignore the KASAN tags when splitting an object
Date: Tue, 22 Dec 2026 16:10:52 +0000
Message-ID: <20261222161059.2390225-2-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 37F1220017
X-Stat-Signature: mzwcx7tgs8hk4tiyb8mn7tmqrfr4raid
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797955868-690882
X-HE-Meta: U2FsdGVkX19ZmehhjGZx/ZMhKgz8Ri0irONDr9NonTY+AzZfBlY8fl9QaAH1F17FVgkxdswZdF2QS11lgujGumYzWyOx+PzVeKWD/lpU/b80Cv/NOWgbJAfye9gveTsKoqH3ugvyL7UGGc/0cSk/ARjgAOx68lN6kdQkHhJ2rdTvChgQkg+0MMSMmCJafQQmD4H5wFqYeRt/J8dwkzCyFMSZhsFfQ9xOh2kmfCodUWh7suq5VcaXEH5yKU6U1BtD9mf2uXFMLYcCZL5AHxwKh0a7v/KQDkRY33DCSA5s8GcMAkCvdrXy1X8F2MOp3/Dk4HfswnNNF5gdKJspzbiItk4SLEw69cqvaO1pDg8ykncfz0i9xqNQ9wzqS/ZeUe1/QrDNcBYkvhEJvDaZ15ZUidO/lw7f4ccwvufUK0F99x0NzEJHlvk+ulkUtzr2oDQL8vmwgtkl0g0hfQvGdPLWGUgDdTPJ/RRtUD94YlkLMRgZvgG9JMsWtGLfa1syJ7SGJYixkRBJz4XN6h+WkV6u+T0zjn8iHU8Yz1M1ZgNtYKaLdaL2ycA0YXf7ebz2jhYfbTAefeUSrhQCc7ZQ+QDRJYl0mUrP43iXDt0PeeRO4ILY2Wcci3jM58h0mSwZICFH9mkoL7VQD1+zo0UZ9oJc3IUeHmpEs7bmcMCzE7vC1ZonQhKugMApUSeALyH9n1gff486LAMHGWtQpwIw7shorNfVV7FsO8sM8uucfzBXmPkdDRCPFyuUjXsIQoEJyYeMcJ7hzii+McSzT7tMezavzP8E1hIAg4dB2IExeCEyt9ImBv1o3P70ihXMwfMYAdbRox1FrbQSN9rQ+NKbKLPdA9KdZIYlqPeWGptU4e7dO9QR5CIVsFebzaPdI5dN3ZS5kjq563ecAQlWnQ45DTAcvZaoHWWhA/fY8UBmO1/87IZLc1U58GQaPpe3YyCJLBmhLn5metNK+IrDblyQJWs
 OCzt7mKq
 zX3krLP1j9xiS9Zwpz+uRAtHLE24XBCwW48ORX7MkhKRX+ZSWF0bJOCDLuq4D7jrDQU33Nk/kbpFJPjAPRoqn0JJ5K6qe1FHCtSLmpZIB7us7T5CByE5UK13y/WPSgUbwILh9iU/8XtDZtTeyEsH8PZe8HvyhjfQrELLCE3pfHvvmh2SFfphnTkMOePbCUgaecJjcaWkZSSb/jQR+LFW7NVNwfe5ApPfglRHuZSAd1A6u7yfq1MZWMvdm69Uewp81qKl/dHudlLhNkMKZsWF/6UdWD2svhARbzTEW+In34dugUaO0qICdCwFr6Yu2BgbjU7fGakwuUOFuTr6Z72oHLmm8weZFPNC0hOHf5us/n9m0f4zZ9FPd8q8tFiDLWMppJ1NL9ZbPG24hFPwRSnFqwaXj9NiilxbbNcBpD7ozI78L2Y6R+Wnq2v8EGNIum6MeyFxav82lcfnfu+Fkq7XW89RmVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

delete_object_part() computes the size of the remaining objects from the
address passed by the caller and the one stored in the original object.
With tag-based KASAN, vrealloc() passes an untagged address while the
object has the tagged one returned by vmalloc(). The retained range ends
up with a huge size and the next scan page faults past the end of the
allocation. This was not a problem before vrealloc() started freeing the
unused pages as the other callers do not use tagged addresses.

Strip the tags before calculating the sizes, as already done for the
object look-up and insertion.

Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 0da7e64e217b..886c11341136 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -937,13 +937,13 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 
 	/*
 	 * Create one or two objects that may result from the memory block
-	 * split. Note that partial freeing is only done by free_bootmem() and
-	 * this happens before kmemleak_init() is called.
+	 * split.
 	 */
-	start = object->pointer;
-	end = object->pointer + object->size;
+	ptr = object_tree_addr(ptr, objflags);
+	start = object_tree_addr(object->pointer, objflags);
+	end = start + object->size;
 	if ((ptr > start) &&
-	    !__link_object(object_l, start, ptr - start,
+	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
 	if ((ptr + size < end) &&

