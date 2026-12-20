Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67D77606A333
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TE72AooP
Received: by kanga.kvack.org (Postfix)
	id 68C916B05B5; Sun, 20 Dec 2026 14:37:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 663556B05B6; Sun, 20 Dec 2026 14:37:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 552576B05B7; Sun, 20 Dec 2026 14:37:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2A3B56B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1AE0F1A0E8B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:24 +0000 (UTC)
X-FDA: 85565370408.08.B45A169
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf05.hostedemail.com (Postfix) with ESMTP id 527BD10000C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:22 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TE72AooP;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795442;
	b=OvKovYNpyCYYxuWHFK9UusDIV0AEoVEuZlMQCXGuFUvSbPuTmPCCYQ9y+IwfS0Gw0btVA9
	JwcWjS+yURJEhI169ZQ/BsRWdyyuh4Ee0UMZDigz//OfJbR8ACEL66eGCoC0hpJM94bS61
	1Nq/jdxQEHZul5IfhXQUDsydIjXMrvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
	b=x5HP8CbEWu6iLXu/Dh3B5vG6m2KJiOmIQ+X8fhYQ0rkMfpF3EFO2e1qJeorVuVBywISBeY
	H65Ihty+Lcm5IDP64MVupDRjWP11T78IywLrgU2LAKfH+JvVPsJw1Nt/tKYhsFgTX+Bw9U
	GSEl0MBDJS24q5qhhdMowYcUoLEYB4o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TE72AooP;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso501460d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795441; x=1798400241; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=TE72AooPVbX7/r2qpEOEOouwxLMwqJgLynQLgWbQKLPErwh0O1rfeDZT/XpvowZBYv
         Hv8eGm6a/NtwSZE2z5ZAOopHlSzJKsh6Y9QGMCh2fwRwnDgl6S+WjhLLepUnT+BooNKI
         fTnockn802YlJbUjteNS4/kEON/oXkiO7K5hApRdSZyDHMxZ6Rwf58tvyHrWgvVyaZl/
         OQ6N4QOzhYGMNNSrKMkmyZA52zYbRRBleLMYB3yhQYd0j7Axq7RQqQaeU01VDZa1Hb3a
         Qv1kHDi2wetMNcLIFHogZyxByYffVDuvIKFDBOQFyUi+R2RtXHclRWMjiE6SUTY+v5I6
         +lvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795441; x=1798400241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dM7LZEMphihD4py1rXmfXuy0XAMVgOJJjxPSirjtFD8=;
        b=iQQcBr2AOAYMUtGKWDeGe1W5iqrcurb6CgeVXZSDFvYQVG+K0JaxgZSSVlCgbk0ozJ
         Ry88HdGoK0VhtCdgpnnn82diuCQI+K8/WXmpCuetRb/JJ9nVvvEti08gnl8bi9RBbS+0
         5SDQJUYTAXiVpgln1KeVVy8+vTFU1+9j6Vlp8l8eOtBxXGD7Nf0Ay/GADzL3m7+0E5+e
         oGnZv1bnyfJISd+fACLC03XxTrCMuPJcUhLK6iDnj1bQHVMGj0IhZUdntkttCWg21pYJ
         fxyiQgPYt6Un1I1cO2RygxRD81/odcUc3EUt0tePCd4nIFkAhg5BajSqQj/BiZYw6MlN
         tJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFB0SO2lUfrssrcm5NwIVkYxOQ4SHPdhplY0iSPDSvyQJ4LO0FKIg6kluXDu3ri8Gtt6b1cqnrwWw==@kvack.org
X-Gm-Message-State: AB4q+uGB08k+4rVy4olnCEOonRpeyWCkav7vw4wbqbdwp+WhNPGn7cJ7
	Hq8RbD1025QzeYf4vG1voxyQ6rSnvpX5xH/+SrLIXmmrKk7zQz/ndH8=
X-Gm-Gg: AZFdTZcb7mRW491Wfc2Y7ORVB506iWUG10szou7l56v9x1CK6TFU7/NR2+oywemgzwX
	IMQ6Dqtg1brn1/u0l8jKEZyYBjvi/AuFrMiMwtLe2fbNAZp7Qk8iVojH5sCgHDE12Lmcy3kstj/
	KyFbLdJWZb1TKxnpSKpgPEW8XhNo5YL5+TA1qArOeadEuSFA4CiYPIDghLYfnD9Ppq/3WRCDI8m
	fMceWsb1WIsudsuRQGjY7xseugP93RMvu6Dr+ircHBdEFq+p3Keqla3Y6BjWpwxRLW7SZt+SVxx
	Aa3Bv9AUzWntgIUahZC33KW6C/yW5c/87GDseyFIFDKcKwXpiAZ2mMk5MhPkebO4V9yXPpP4l1u
	i4vX1aPKC1T6y3zSI29F7WxM96O5r+ffH4JaV3Ab6/UUALj92SKhWUTW82WDygiocOpqqM6nTFW
	OZbKXHqmesWT4J7QiycwxE1X6ZqeBQgeQwzxsYzXuIWfcGbWxTEwnzvy1nQNImSBnAoWYA6iZbw
	ihXJ1hsywnMpOpv92Ru+OVTCO0zNHpoF9OON44YYx+UTFB7Y8pgOFLk7v5TZ7QGRjZgEK2hSX59
	3Lh7Y19rj9R2Y3hTWdHc8y8RE6V1SSUcO57SQzSyiBMSYrG/xrCRPdwZdtYFwt9e0eFtD+CcXia
	r1+gEPqbsJ4lghPiccg==
X-Received: by 2002:a05:690e:1182:b0:680:ccaf:a09e with SMTP id 956f58d0204a3-681d9e7f85dmr1576164d50.45.1797795441343;
        Sun, 20 Dec 2026 11:37:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:20 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 2/2] mm/damon: add KUnit tests for report queue behavior
Date: Sun, 20 Dec 2026 11:37:13 -0800
Message-ID: <20261220193713.65239-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 527BD10000C
X-Rspamd-Server: rspam03
X-Stat-Signature: b67ebueoyi158amuu3fjydwiodds11g4
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797795442-282271
X-HE-Meta: U2FsdGVkX1+j9r/rU3wdJQcfApbJ5hQ94lveYi6oZPEGUpjwL2Szlu5A34ecBYKzZzPHccxmXrFbtHr1Qr5TV7heYoaWQRBBq3NafRDbivs/MwNqiUHCUQGpbbygAnOvUDxiZCV0PtMQTjJz3UWIPk3G4Rgbw9AY0uBYrjDq+7vRhxIDGbAYA6OuLKDr3Gy9j+EsDzyAWjRu8zBnM8WSvta3N4AhteS5xb3ANE+mBLkfDWCJIB6+XyDy8COd/qZxEKYyV8GA71cQ3ymuIqDG4TBWh0j4XoaB3pxwNmphR7wVeuedDsyNZ+x5qrYWZ78WO35G4xkdkJjiqrFJOmOjPW1HfBjLVB2Bdf6x0dF5J/ztuGv4ZmChUtri+MZ1mcBDnycZ+aviWZpAJ8WQmiAkD+tb6F2EwkzFxea7VZl0jsyyyqMBsmRlQGPbev86qPbheLPXQm0NnzP4DlykaFDq0/dkP4Hs8+iMXVhJa1wNPCT4NqYbVVE+U9+5QYcWh7y1HMUmLBFbH6Ei6woRcYqoF1WKDuysjzwcbsl9xI1VHt8RK55H6cJ/c/YQSnaDWY3ZYtOSlbAhnZuaAlqpfJflyQprQbGzvVoC7nPvEscNHNlzpKht2QIROZY+zOxWRBKhN3WNBvAJxbwTFMXQmyurh0Dd3t6wqZttlT/z7RVkM1/k0Dl9qxh/tsz3XUC2q+yk7FusgHlZlKgZ4ij8hBJOHFxLg1HbbpLoiSqVBrd9//6NtMvgEjx80oy2t3lUE952WDtyPLLKnWIbG+bBY579uoNrJNtxN5geQWX+qbKgGBwKrgj3ITZHOvSKVqOUwJTG/3HbKy+4yaEQLloyumITfO/wIY6WG9aEVzbdv4dnh/7ufq8SgSbHLKLXJGHjHJcneUrwhpQAh+4bcr5COMXG+uvSKsro/1/OOZoOfkuXrtD1ohSsoJt/SWuGKNa9vHZJ3ZZwDVJFtEZSLKcfOnH
 ddutR1ig
 0hkhIKSf/PchNZDZDZaDWV7OO3qMB0JgylyAxet/dUR0gIMHFJLfKk4v9br9tJFvciijcv5LNCL6drXz4J/Gvn73hAU7/enNBkvMihbpMLVuHx8J/nJMRGr0YPLTzvub8wgIyx+IXvrQRUwo4LZ5C0STR/cjkYoSSZQP5aAlLfWv63oIRPSFSKUFujxv7+ZOQ9nv1pvokbnl2nBwj9B89ZTlvldPmi8G6YNHcwhemXl1LIondDKEHepY1DkEsrdYGY14jNJhKV07Q1xOP3w4TvTclfjyEVyis6ebgK2XfaFE37tX58vBUk6KNipXDuii8jJa7rmv0bxJTwEztoF91ZuYW2KPmVua43MpTRHSYdiLao3N0xRjpI0IeKeJlzrielaxKHXyDqm+t2zCiw4XP8RMj/CTArpZ3V5gN99TxZK2sGYXRP0vrJ+NpKF43jt1YUP2z67FJe3AFL4y60rQVkcq9im/Haie5GelEZI6q289wWOLAmYYfRcywJKG9y4Uh3mknoPYUF2Npax31xMvEZufq3quGu6RsL+gtmmKs+KsJjOtz7c2pD3kvu7EPEjChNcVPOjcBaeLNJ5Y92bowg0PtSna+EW1cF4iTRUMVd5OjIk2Akr715/HSPXbZszFO3u9i44dlbdukkTs3OgoO9zVN5di/p/FYUviMQPKpTxdG7M0l2mZQdhxXvTibUVJw447UQZBa+z0N3AA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The report queue lacks unit coverage for timestamp cutoffs, ring
wraparound, and busy submissions.

Add a test using a private queue to cover zero-based ranges,
timestamp cutoffs, replacement of the oldest report when the
queue wraps, and -EBUSY under a deterministically held lock.
The private queue avoids interfering with active producers.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/tests/core-kunit.h | 44 +++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index fdc2ac51ccbb..323bb0280404 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2556,6 +2556,49 @@ static void damon_test_phys_addr_over_4g(struct kunit *test)
 #endif
 }
 
+static void damon_test_report_queue(struct kunit *test)
+{
+	struct damon_report_queue queue = {};
+	struct damon_report report = {
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.addr_range = { .start = 0, .end = 1 },
+	};
+	struct damon_addr_range first = report.addr_range;
+	struct damon_addr_range *last = &report.addr_range;
+	unsigned long first_at, last_at;
+	unsigned int i;
+
+	queue.reports = kunit_kzalloc(test,
+			4 * sizeof(*queue.reports), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
+	for (i = 0; i < 4; i++)
+		seqcount_init(&queue.reports[i].seq);
+	queue.size = 4;
+
+	KUNIT_ASSERT_EQ(test, damon_submit_report_to(&queue, &report), 0);
+	first_at = report.jiffies;
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at + 1));
+	for (i = 0; i < queue.size; i++) {
+		report.addr_range.start = 10 + i;
+		report.addr_range.end = 11 + i;
+		KUNIT_ASSERT_EQ(test,
+				damon_submit_report_to(&queue, &report), 0);
+	}
+	last_at = report.jiffies;
+	KUNIT_EXPECT_FALSE(test, damon_report_exist_in(&queue, report.type,
+			&first, first_at));
+	KUNIT_EXPECT_TRUE(test, damon_report_exist_in(&queue, report.type,
+			last, last_at));
+
+	atomic_set(&queue.lock, 1);
+	KUNIT_EXPECT_EQ(test, damon_submit_report_to(&queue, &report),
+			-EBUSY);
+	atomic_set(&queue.lock, 0);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2604,6 +2647,7 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_call),
 	KUNIT_CASE(damon_test_phys_addr),
 	KUNIT_CASE(damon_test_phys_addr_over_4g),
+	KUNIT_CASE(damon_test_report_queue),
 	{},
 };
 

