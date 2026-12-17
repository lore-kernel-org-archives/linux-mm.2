Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00833606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YECipV2S
Received: by kanga.kvack.org (Postfix)
	id 4CD6A6B05E1; Thu, 17 Dec 2026 15:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47CDA6B05E2; Thu, 17 Dec 2026 15:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36CEE6B05E3; Thu, 17 Dec 2026 15:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BC4ED6B05E1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:52 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 43D7214048E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:52 +0000 (UTC)
X-FDA: 85554689304.30.C6B0142
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	by imf25.hostedemail.com (Postfix) with ESMTP id 73627A0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YECipV2S;
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541130;
	b=byy3PhvwSibnKfn0h5L00i/YbMphX4zD2tKREp/a1B7sURTGBVj5a8ec7LfavJHuUeMK7f
	4nw5tpRf6H8uVeFzQ3MZZEp8KibSO+Rx8a/6MSls0OsqowjB4UMn6Blkslq2su5Qdi5js1
	jV9o2j/n/wHzmXZJgAjFvhk30xUC4Lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
	b=FDb5cmtzWucpe7BWnDcfP3aHqOc2FineM6bVe1jMuUuZ0+TUyetBkAtlPEgJkBfQD7wNme
	K4Dk2x0tkzuVU+aZmbhbIbzywtR34WZvV4qhsep0X/3APm76istDyXP9ikAKJ8MQqfgIe0
	+In1cXLI7UXqCjJF9/EU5hSktav8xK8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YECipV2S;
	spf=pass (imf25.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67dadb25d08so424862d50.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541129; x=1798145929; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=YECipV2Sa1T+IOpkSfR6yqbRvsDXbqt1K16RKhcn4N24qv0rEea1g9KoVMoy+GmFh7
         ZGKHeGY21XfvG+Sg0M5PT2xIQiHuM7L8fSYKnVlbiBBlKdarDRJyJa7blYR8JP6Qd2Zk
         OMGkOQBZ9WGeN9GdsnaV12u/mHThYfCCUaiuBxe6fX3YUaPykWLfT2RhRTCKw26Npe80
         LKcve9UW5q88O78hXcMZzPUlJFgjvOl9lN//BYhoMdT6Iligry0v6LcngDvkDSnPfZDF
         s437cKuqS5evJrr5UV4Wxool4J6l2nb52N0WEIrALy+BCW94y+obwhrBD7tAiaNABXIr
         lFbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541129; x=1798145929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeiRSn9LI9QMoUv6LSTI1ctprd5sGTfnXfV3CACPhgg=;
        b=CyPkyUngC0uidJYNLsmBdg9YXdcurVmBqWy9PP29pocYhmCfN6U5LKpm7bw7wL8CS+
         fXPpuGSgzkn8286WJRz3URfbhjtije/4jQCYUbm1c/QbDFzqh4Hod+SlOh7rmL3PriW4
         v5ET15qw+A7z2DvetGElnwg7rQz/AVO/AP572slDPexN2vZ5rK0CJZQTSYiggIjiaa3P
         sjH/uxkoU51eLbm69/DmgXZeqiYQrXUE5vUt63wUmx6DIgh/ot1kLIi05enjD1qOHK+s
         D9b+F917/0qlwaGfRd5G42a/UtEiDev306T6fisk8+hsn9HgGt2gy5UAVC5Q8GjoQg0i
         bEfw==
X-Forwarded-Encrypted: i=1; AL+hErFGXml4mKaPCf4spzuxpAGXXCrMph0oGM4s5RCllEoKG6Ax8EzzgxAKTp7m+DXIXyOFA2zuix7aHg==@kvack.org
X-Gm-Message-State: AB4q+uGdC+p+4x/PzXxheO68iN7egBQ+7H04roZmK9dFR1BK9N4BCIk5
	9Osv4bI3qdqMRuM2ADyCV9+eFEvABV08ByECbAhznpUwNwzRfqfqDfo=
X-Gm-Gg: AZFdTZdldJ92KiZhNbWfDjD9dUZ6rtTR3eX4avXRGrnOKdB4zc+w4KzvQNC0QvXbEW/
	13BlyfO1o/Q2W+yuivZf76e4U+sZ3U2kWarOxMWxylZQwtDsdkZ3S3usUP6fLGIfATDh7mYCy8O
	jaMSyNANPFkebLVwRkpnmxytMdOZDnsAbUvH5roOg8UqqVMAGO3jGalsETKrRfuK77fKdUCECZ6
	Hma/zjdxmq71WkysytVdV9hfxbV0StFYj8GQrVQj3sElQJbg+eQLEp22WcJXG7FdZbATejq8yks
	S5LLtWxqcgQKG0HuNSxCslAmpjSwonc7aMZYWg++wDO8r9g+fVUjXdxh2wKi6TninQf5j7fZNoz
	CoWJo2tseVHfY8K2KoYuUPLwXr/lMVfglqoiHUUZwtR2dNhKj9Nt8q+S6wwqcIPD8GhFqyAm418
	64I5UnLI297StbjBxEeDJaD47Dyvdaqxa8Qb01hEzU+mWS1cso319ZwCaEWEvctJxal3CFDuN14
	TGPo7pVplled/37dzJ03y/2CqT+m7MSKcJimnNwzFrN6XFRQpi6cvoRp/XT6/kQnwS0Lj2/ZFce
	twr1kDQMZwZ4KKc7GAJU73hJiiOCaI59U1iwDPcWvnzhWgttMYuti9CpRv5KeQkrRfYoHVI9QYG
	8+phpxseM9DDY8jsFqHuTHIk5P2q4S+OlXh3/5Cg=
X-Received: by 2002:a05:690e:4792:20b0:67b:efba:9b8c with SMTP id 956f58d0204a3-680bd5cf777mr884736d50.90.1797541129416;
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:49 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 2/4] mm/damon: reject empty and inverted report ranges
Date: Thu, 17 Dec 2026 12:58:43 -0800
Message-ID: <20261217205845.42772-3-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 47ui9tp91omsmp5sym5fbd1wji71r8p3
X-Rspam-User:
X-Rspamd-Queue-Id: 73627A0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541130-49247
X-HE-Meta: U2FsdGVkX1+9tAQ5X6caeqlazfugP3sNdEhNhx1wCd4XCeL6CVYPfwoAGAYux8bwYKF3falR5WpbF5LZ0w6v7o64OvAoi7sOV4o5JOklR4GIbC2KRwvSbtr4ZFVvjmo7sYDxJaO86vmtOBh5EFs8Uq0hkIhT74CFJK9mjIPZHYZn0TDLyswk4nWd40c16Z8aOnhtCcvMnDlEzHrdwE8XIvhf2oWx7Th2RUQrre3j4afkZXv2fdAtpwm8nSe47JWO/5leKCVBx9jI5k6lC74w8FRDLx+iCMvvjwvRmS/Y9JcGE2IdyVUmISv/IP4yAsngUiCZPUB1ja4+89eHLA24ie0vvq4yx8nXFV7hBhQpjYFbWhs1tUddEIm2ZCJQ4Iz5lD8p/MNh8pvJKsYFRqzXw8dib1s6yoslku/b1u3T7jJQ1n9MWZyfmUYHQ9nXlCyJ4vh9tNobe/EP5/HaG5TuOXipfm9qbcFjQ4/U2Evnc2dNlcGW6quzCozcXBejG6MqMHoxNIGRSjfAJQVi3DRn2z5qbeQOxYMS1IJFzHsk1ZxuV8Sl9nmbCEkTwlFqrhrW8+OZui/LZsxWBRS0tUP1bRVO/arUXEvhKbggHRFPhv6o+o/ycRI1dQIx+PzdX7dt/86fJCp8bvUZWMcSOtlyZ6rTTWQESxOnF3Mf189r4Yan+BoPd9Soy/nOW5klYzgr9FN/S6MBZV+awhnHxHUbZ1j3Sfx0r5T4Wc831kJD688HzxXTmUzZgN5mu9kHxzz72Kachij3xpZxWPEOabauC/ZoRTBfFGYy/UXKj+kuLhCUh0+cXsjVj7rWIAx9kJIt9nA8T2Lpzy7BZSGQNyD3qsWXKnTVgtN6rtvlWeM6Aw3qb4+Y51YInjhFDjJsYX8afJE7aujy+0S8WfhVeGq8hcxC9Znp8Zul1Y8nb8o/ACLQWeAZ9VWTI0oWKWvRycb9xrlT2nM6FSBS0eUmyDf
 hgXm1aQV
 GMLhnq4e0nUDguw7POAVWy2NHefa6AaQWTfM3oEo/1tfEZhung3eUq0h/gMQF3inh9eCIDgXI9I5SLB09G/0UFXgYhMfMacNCpnzXekHOCokWvj8eOOGE8X30aTGgQT+BAsdaqR4DbNWeekKEN5xZhTZqgJD9MDCaDNUwX7ojDbdLH+Bihibk+NG8F7OTf/N9iHBOZL8gf3llDNNwuyC5FC/clIi/YAcKoFInoynTMbn56q2h5D5zlGqatbP8uH6jjH8uL+EMDDd+cIqHwGBTjdKhCWhxJ4omoG22C22hKeVSEtgscChV1tOe8cmlz2iSEvRlkUFTZLge8pm07QsLg89QVdf7fmoll6lyJfSzWuYYD1JJFGFhVGN/WvBZ3zmd14shr+WXOCQCle3TgvGi3v48rwOFQZy3Gmob79jQvNcE5pqhB5vgv1TtW4ueiuDAiw9pHGmJjH3vV9a6PlrMJdsvwRvDGKcXeJ/yb5i+9SQM5v5x3mLJ1Z/9PY8B4Okf1XvSsCmCIW+hWGasg9+DsOHlJwslk5NN4duMNPlYx9JHojdDtXd+Q4GzSe440dwgL+WYkBHEwTL/7FGusowJuLospE2rNTx/2GdbbxqEvK7WK1e4g9AmfdG2HCmz8vO+BYKr11azN5pNIktv3dYUycNvs07FKFj3ZIbeH3Q4bCwGfDeAr8XQgAP2uwV2u+kri8iFP7cch8rngQE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report submission accepts ranges whose end is not greater than their
start.  These do not describe a nonempty interval, yet consume queue
entries.  The manual sysfs producer does not validate their ordering.

Reject such reports with -EINVAL before stamping their time or taking
the queue lock.  A range starting at zero with a greater end remains
valid; this check does not validate physical address resolution.

Update the DAMON sysfs selftest so submitting from an untouched [0, 0)
producer, an equal [start, start) range, or an inverted range is
expected to fail, and verify submission succeeds once addr_start <
addr_end is set.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c                        |  3 +++
 tools/testing/selftests/damon/sysfs.sh | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a80fd1425d94..9e3dfbc54753 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2378,6 +2378,9 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	int lock_old_val;
 
+	if (report->addr_range.end <= report->addr_range.start)
+		return -EINVAL;
+
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 8a090b73c4e1..d18fff859356 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -520,8 +520,8 @@ test_producer()
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "submit" "valid input"
-	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
 	ensure_write_fail "$producer_dir/producer_state" "foo" "invalid input"
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
@@ -533,6 +533,16 @@ test_producer()
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
 	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
 	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"empty range"
+	ensure_write_succ "$producer_dir/addr_end" 122 "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "submit" \
+		"inverted range"
+	ensure_write_succ "$producer_dir/addr_end" 456 "valid input"
+	ensure_write_succ "$producer_dir/producer_state" "submit" \
+		"valid input"
+	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
 }
 
 test_producers()
-- 
2.56.1


