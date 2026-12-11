Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F3B4606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M+IAhRLr
Received: by kanga.kvack.org (Postfix)
	id 689446B05B2; Thu, 10 Dec 2026 22:09:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6608D6B05B9; Thu, 10 Dec 2026 22:09:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59DBF6B05BA; Thu, 10 Dec 2026 22:09:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D8A46B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:43 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A170940909
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:42 +0000 (UTC)
X-FDA: 85530222204.22.C62A7AB
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf26.hostedemail.com (Postfix) with ESMTP id BCBC1140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=M+IAhRLr;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf26.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958581;
	b=BsHHwUoUlqw2+wQFxHwGBE8v16yqcMw6uaBUkTF+CUnOZUNBPJiP1tGIxZ+6H4lKD9Pc/9
	xp2r1BdjyR0SdYLnSGB6Knbn9QuM1How5z+OdRqLX4XmzJm237BaX6IVFUfYC8+MGxdYyH
	RSwVZ/arKktJTXSqDUUaIRdCLqV+1oA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o+aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=;
	b=MGy5kBSwUTRT7ZU93mFk8+106UpB0AeW8DV90Brm/P/H0juxqm8dy53rQrjD9QpuoiZO/L
	kC0xA9l5v5W8bEBxsh9NqGrd+uTKHe/mR4ey+O8ICjwR9oXMj+clMp9B/Z31Pt+thl6HuF
	HHHe0keWjN3xp4RBKjtOo4hJ4BoiDwY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=M+IAhRLr;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf26.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o+
	aq6Ha4xMoErfbnA/ZXbgL+IjM/Y9MDIvORI6Ka0vU=; b=M+IAhRLrwAeAAqB0K5
	8huxGJ+SJ2zQNDFmXAeS5xhDrn87tDcZgpz7UPaOmX8opqMN57Nv7UZWxCZcMF0q
	3Xmcd7EXwUqf44vMSOtS4oi7IJk1ic+SSe1WZaU1sH7UaxcGGdIxEJ5Dg/+8Cwjs
	cZteShOXZMwm4JR7ZZawcgDZo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S3;
	Fri, 11 Dec 2026 11:09:31 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Fri, 11 Dec 2026 11:09:10 +0800
Message-Id: <20261211030914.2026084-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW7XFW7tF4DWw17CFyDWrg_yoW8Gw1DpF
	Z3tr18Gr4qqw15Xw15Aa9rJ34Ykr9rGFW7AF93K34jkFZ0q3W2qryjvrWYyFnFkry8AF4j
	vry7ua4UZayDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxhL8UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wsWKWsbaWvl-AAA34
X-Rspamd-Queue-Id: BCBC1140003
X-Stat-Signature: n6rjfatj5ufp8ndopdr5m5xwqu5ikksr
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796958579-910262
X-HE-Meta: U2FsdGVkX19XwG9kimuRXAnPiEo0jWl0Uzy7fpIPN9Im0AWFm44lPC9yijR1GGnUo2xUc//bZOSFkpMIGR8WVK0Z15xcOsOiDVYXK2J5StbNeEsC6E40GF+pyt6dp5RDT59ldGbx9DnHkc6aItuAJxbMM0at5ThiIkvXqLIJf+c6WvaUl3v8D/bRnErQIJApYRNBn4X4CVGF5+CDQgX7arX14Xs4QWwjF1NCFIuaQQcEL/MlNkdAXXDtSiFH4O/zsZp9yEGWC6V/ikAXRX0uLHNr8cGKvN48RJy8PaXlmvolD0WcflQzXzaP11IXoV9K8HbOEx8KZLF6DEUYmlZ36DPA3qOTC9zdBpGZ67AxknVgVO6jrEPTJTE3Sy3L6+xUaxNAC9Of3lX3nPbSUPhq33iWeOKUhUkXCcIQEfyvl6OoD2Y/OU7mL94DwuqgIAEjP7NM70l3Vy0adgm2UiRMEIEe9QqCT0t3X0ig2woL0f+5BLNTsUG+gq48QFotFYfMquMGU6LSxBons/PwkAQ4QJMuFeKNSHcCs3x3LHdqonAgyiRnpDPEStNmAd1SZvbjY/V3alwKWCtSh6mJILEDvYFH3+myamBH5R3P+LgVtz4xfAJczJfZQ7KWhu14QIL0NgdkSptmCkxBtqS0zPBBdCC/7R+/J/RccEaIECYzgRO52YCIHl/15xqou1pFzxZ0o2mW/cpodaZove66ZmqaVaNODI2PSBdFhZ4noeYjssYG0AJgmX3yn6PoT0axiHmPgzQNhfCg07jlufLqigtL1U8YF9KC9/Im705yPbFOt/GNe4jFuS5RVGaJH4O3rkylftykZTsTf49XUUZBb7EY/VDoCE2VFG2N7HO8UcbZ+twxudiZyPFuXUDzeBAhVMDowlHuYRKa6dSfdLSGGyl45yJDHv1TGCSDWcEZBG76Ob3fGy8mh/yvOYQkrTYvEDp9Tc520Q1uApVFmeHBbnF
 NBf1t8yF
 9DxLuNTjatpAbwBczXEXdZ5E8LEiVa80IXawp+7saFEvjOetL+EnQos8CJaW/e4nj+P+eA7zMWUKGEBlVgMVK5kEiPKLhTmjNQ5Ib9lJ4hit+C2nzebE9maVRb3RfkBoh+zWiW10Vt/NKgR14MYOzAn9T7wqwETnK6eplhyz13khYgnLkj1Cp7owdvrqDszKp8m6jIIcPqCKtNy63S2HysM77uFxEAbu9NN0rhvOqsoeMHMFxiWhAoerjU+7baN4iqfJO1gPVK2VvJskPZ+ljyTOq5BIyAmPl88MHlTHFmN+7TF6ICduSvZoZE/osudwhoI9Yq8adPozHiAvirXFhHh9yobqjb+yuHTJ3pJjZb9hBvluKT4Gee+3LCU4FyZAdbJzhf0vI5E8TtQwlAb6k0nYoeLZw4sdyDe2UFh54QYng8Bok6FAEaPUjGVQuT+NTjwyKUk00skiU0Jc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_age_for_new_attrs() converts a region age from the old aggregation
interval to the new one.  The multiplication is done in unsigned long,
which is 32 bits wide on 32-bit systems, so it overflows once age times
the old aggregation interval exceeds 2^32.  With the default 100 ms
aggregation interval this happens after about 72 minutes of monitoring.

The converted age wraps, so region merging after an attributes change
works on wrong ages.

Multiply in u64 and use div64_u64() for the division, which avoids the
32-bit __udivdi3 helper.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..dad66a02d9cd 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -988,7 +988,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
-- 
2.25.1


