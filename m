Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DCAB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVY2k3U0
Received: by kanga.kvack.org (Postfix)
	id B5D2E6B05E5; Thu, 17 Dec 2026 15:59:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0DDF6B05E8; Thu, 17 Dec 2026 15:59:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D4006B05EB; Thu, 17 Dec 2026 15:59:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6864E6B05E5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:59:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB88C4045F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:54 +0000 (UTC)
X-FDA: 85554689388.19.AB6EB0C
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf11.hostedemail.com (Postfix) with ESMTP id EABCE40002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:52 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WVY2k3U0;
	spf=pass (imf11.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541133;
	b=Z9tpwJ7aJUbhRfIBu+89w3INbfJ8RdRpwHnJ59tCNgt+A1ClD1ShCNeZ+gBaAwOD32/XGI
	HqZPr6OclVq4Aa/SJNNcpW432gntEK7elvHR4jFJF76HqJ2lFn1kqSfLBdcXBZEkOX6COU
	ElX80J3RTktghPGboDiDUtjRHEKAN6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
	b=53fpfPm+/86ech72Nn1TUBHOJhAxGmhimXrwehfsK0Wc7MZZo8j/uvUv9qiHdTW1u6/4cg
	pTCnJDV4TMU/iMQT4Y287wLb6STgvy8NCTekwCKF+1vfQ3xSaiEMTh854FO5Nc6jKhhLgS
	jW1X0SN/wE6QmjXjEqfO6RQhSgy8bYQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WVY2k3U0;
	spf=pass (imf11.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a99b559aso364429d50.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541132; x=1798145932; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=WVY2k3U0bHICPkEASP3Vs/obcE3Vg/odQh4bBerT9YFL0Qo9slZQi6w5jDttBauflf
         Cl0PodLBcXBSaVMYsaGmb7PNjg2g3SezHlp2J5ggziejOfawkRCGBkyaRtvvyrS+/opj
         WOQtFVtKQZsBZVvJF/ml99bW7W706KdRUYlN6xvqPaHDJd+mQFZUwlhJX48Eh/eqFRmi
         A1AaljSQrxOZ6g585W2utq2/GU+DvyhFRQ6DbrKGLi2iIgulglornqb4/l5+XLGlYY5z
         +30hz1AkHtssUc10FyPwKn94hbSjo+qc6F5pwsCuSQqzeA/yLH2a+N3gHmUJ3NoBs3gv
         ZwcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541132; x=1798145932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkayRUlYv2DZvEfGqpcP91KOuU4EcVGs+8oG/YG9KcU=;
        b=fIazyPRjtp7n3QwIKpGIGdoVg5pC1kpB2AkfdLlwr4frl/+6lLhfLYuro9L6IhWCGv
         G2QjQmiUQ+t5k5dA41ZpQq+ZyU5e4T3hfPy6N0reJkFThSdrW+FUR1XZ3B3KNizqN+6l
         +LuwEqtgCCMKSYo82jp97tSMVvNp61HtzdUFAVUMy2Sa6ATDEGD6x61HZUBlQiEt03t8
         Vv5pDk3GWIu8zdaG/KevegbZnSkfumuYKNgZ3637Hq8WqYp7F2D1D8RPXh/xXH+7fliL
         /J/ivA8lvyfeqLJZYIXyHBTSfwCf4KXCkvSPNBNDaU70mr6np9W5xNfSX5GTBi8/Kyly
         mfYw==
X-Forwarded-Encrypted: i=1; AL+hErGU9vW5ENguBWg5c79E/xDwU2HhulH5TzQ+ZNlmVNPEuXdzYkJL76K2xfTdHjvnKbsRCXrzxVqlrA==@kvack.org
X-Gm-Message-State: AB4q+uFWB5Pk5T67a7lmNfDEmk/O8D5kz0QDxWnU4d048m9psyfjOBnd
	wUOg/W0odPhz7huXTqQ1gOa+gEYFzBmv/5eXyn1jJEBnIv/SX1BjBJNhBTu9ZUNEXg==
X-Gm-Gg: AZFdTZeBt+gdv2pZbxSuBhgJNY8aj8rd/LfurNVHqcQ3XCYRVthcA/kJ0iBqkyVv2YI
	zXkrHtKH5FuJXcjW20r7IIb9tzSl+M32Kiq5NDVD2xf37NMG8iskrc6fArCQdcWoXv2sAoavS6p
	csGflYhzrRnb0EiotlPOqUxhPfyGTmMro950DjKeqkJQhcZm52HuNSEH0KisQTzyvvwFob8vDI6
	/UprlIGaJbwdmml38lhZAbNFJ4zaAAy3f8XYx63Cx4eTfuKLBmUOCMi1gNj23wJpMzdkDjqEm8m
	UoaAVt6gQsXe7J0+ZRx2SzcK9Rp0hWqULwzzah/4yC9EL4rH/+RFMuPJthGOHB8zmi6y8foQRUI
	w+7Uo2F4M2iazaaeH9dRm7kJxnajt6/ma7Rw2sb/Kfde1yuOyTkS28I2usMFgGjPJ4HPyGaLHIO
	jfTSwrHvGxvy/9HXmA7zzQCFTkD0i2VwUv06/RM6qLjvXkAsQeTSrNVRwI8FyTLyFDO+G/JDH+d
	xFWPZY4u0xUP7SMtjnFePRhAjY6OnLM3E2d+x09InZ4s/fIJ78zZsqs6c7czSB97NBb+NKQswTU
	trHk6NBjRfN8HYrHGpRGppOIZrkFb7y7VjJsyj98Dn4BX8DVEEw8iMLZCv7Qs7uMl9VPvuBzYOB
	D251RcA2v266Iz0T9+w==
X-Received: by 2002:a05:690e:4007:b0:680:c218:7d7a with SMTP id 956f58d0204a3-680c2187faamr1085886d50.8.1797541131915;
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:51 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 12:58:45 -0800
Message-ID: <20261217205845.42772-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EABCE40002
X-Rspam-User:
X-Stat-Signature: 1g5wtscpcbjmopqixfxwgr8z45z7jn8p
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541132-940297
X-HE-Meta: U2FsdGVkX18KZsNEbnSz9PNphYPsydm+ovPxhT7Ol0lt8NvwUivKgTf43KFLZiZ5M9bN3h8yrvzstWsSyM5iqVfnbeAwK16x3FrQlBGMEaTjCoTQW8C+Vgl4AFb+KxDDblc1qthS+TK1eXmMqExtRkMJavxh0C8OV9G+tF4QeFm9wviaZt86ie7nUvoM+aVHZCyhqedtTmt4Mm8QViyYE4I+ERCbCIGVMMHq0fiSnUzbimBm9HtZNaJ4ieePHbUckpmDhgfHU3iKt+AUJO6nNCnTHwJ4D17XOYiAzsxQGVx1H7dgNnlWOYabyaW6bKdKbkcMWjlpaPjR/a5juYd6GdJX9+Z8G0DrdZcHjipA4FAqm7XfO2rgGWjzGQQJqCFqTV8OC9XLmuZgOV6+jWWhHuog/XgfQ9uhU9k165JOzO2QOAO5rNJkAlWwwgcjk7nWFxbauiXBRzHJIVm5WhQuCse9NdFRlF80s6NY2AWGfGKNflVsgqH1vqonRwHPqyZVHnEBc+19RWw92aqaWQ6mQQU5gadUe7lZ1Xe269qMptRDyqGNe+UT1nH8npzBx09hs0iCwjn7B74tBXEwIWkuF38SXlGWek96fmw+hX9R6mySV+mVa51xqUnoSL0844ut9xuvGoDvqgN4Eet7Ghg8M2HEcYfKYJzp3eU/bSoebCM0/Zu56sA5SrHGCA++ZPeJofYgvOkMcLSA57P0Fvn5WEMVmjB0oTIheJAqffpAn1ssRWgWu5G2/Nr8KatYTG0Oz0b0szjhUSO2xP9jT46PFzzCI7747vZBIJxFYYy5t0nh2B5oF9OEnCK+b1AN51hdvUKgjndyChUe/gHdkjH5NNGZGufK5lfxB8SKdUEaIYcNjWZB1xRBKZEPWDSfJNsifT1RZdJjydHKdhA/H92kDCfJazsL6a4QKrJHWY6HKN98kouyZI5EhJt3kYOqLD6GmcbFvwWCwuPTXL0/N0r
 Y2rktDJv
 LgjPofeUqsJJgiMOWsxpuDtqMBYqMtYUaxTwxl/cNu6Kxbe2Q8LdSe7OwM65ymsSeXE0YXUuUUDLiPNlNjMJGzm5enjoPbToiUu1zPSqgA0SJLHY6BSRVeklXOcTcsgEETnAxt5h7hA9EJJDacod/1ifjJAjLzbF6Wx+AWEpUYtnweK7aT1YYtWWF4+DDxjr9JgOmhL7pSiO+7NF8FcP1yegQrrv5FEdizrMyJoj4dv6F7vaKDc5j9fsCH9z/NHqcLE65HvfEzLMpNFtRE7761NWyN1C4Td3D3hsf92S8+A8XNjWLkE7nrDjjfxJp8nn9kV3ixN8xDOIrbUW94GYrWPnJ0QOtT3fClES72CTeJEbP/iDshgyPakchvUMMeBGaBki4nqYtBJOYnQYeAVIqquIzaG1kcT4333EDDfgMXhFRbxQGaMmnTTGVZMbnNUoCWrNTKuwA6NpoqFFKWMhMai52hFyo6Lc9q9AbJIsX/4d1omRqK8WSIOljVEqpO+ctOVgXeuK1zwGXyFMkkOloAogaf+W9HwI22VqpdhsgdCP0ZqSTD+hRXZyfJhy6uCz7+tJWQBNJ+2uvuWUDYu7ax4pkF9FetXQH75fCquzKPrVMdX5HjzrDLZ6YQMWflvZt8ZXjP+I7lnOtynh+snUduExLYmZ/FWhX7EC37KEaPm8RH4lDnwya6exzBGNYMcFjAIetGf7rSdnp+qg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The report queue currently has no KUnit coverage for range validation,
timestamp cutoffs, ring wraparound, or busy-submission accounting.

Add damon_test_report_reject_ranges() to verify public API rejection of
empty and inverted ranges without altering timestamps, and
damon_test_report_queue() using a private four-entry queue to verify
zero-based ranges, timestamp cutoffs, ring-wrap replacement, and -EBUSY
drop accounting under a deterministically held lock.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 72 +++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index e7cef4792923..ed5efa05233c 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2537,6 +2537,76 @@ static void damon_test_call(struct kunit *test)
 	damon_destroy_ctx(ctx);
 }
 
+static void damon_test_report_reject_ranges(struct kunit *test)
+{
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 2, .end = 2 },
+		.jiffies = 123,
+	};
+
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	report.addr_range.end = 1;
+	KUNIT_EXPECT_EQ(test, damon_submit_report(&report), -EINVAL);
+	KUNIT_EXPECT_EQ(test, report.jiffies, 123UL);
+}
+
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report reports[4] = {};
+	struct damon_report_queue queue = {
+		.lock = ATOMIC_INIT(0),
+		.drops = ATOMIC_LONG_INIT(0),
+		.size = ARRAY_SIZE(reports),
+		.reports = reports,
+	};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	unsigned long first_jiffies, last_jiffies;
+	unsigned int i;
+
+	KUNIT_ASSERT_EQ(test, damon_report_queue_submit(&queue, &report), 0);
+	first_jiffies = report.jiffies;
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &first, first_jiffies));
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first,
+						    first_jiffies + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_report_queue_submit(&queue, &report), 0);
+	}
+	last_jiffies = report.jiffies;
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	KUNIT_EXPECT_FALSE(test,
+			   damon_report_queue_exist(&queue, report.type,
+						    &first, first_jiffies));
+	KUNIT_EXPECT_TRUE(test,
+			  damon_report_queue_exist(&queue, report.type,
+						   &report.addr_range,
+						   last_jiffies));
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 0L);
+
+	/* A private queue models a held lock without disturbing producers. */
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EBUSY);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
+	report.addr_range.end = report.addr_range.start;
+	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2583,6 +2653,8 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_last_region_quota_reset),
 	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
 	KUNIT_CASE(damon_test_call),
+	KUNIT_CASE(damon_test_report_reject_ranges),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 
-- 
2.56.1


