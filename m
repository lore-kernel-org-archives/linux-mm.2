Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8186606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGkKyQw3
Received: by kanga.kvack.org (Postfix)
	id 811EB6B05B2; Sun, 20 Dec 2026 14:37:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E6E86B05B4; Sun, 20 Dec 2026 14:37:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B0246B05B5; Sun, 20 Dec 2026 14:37:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 367846B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:20 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9865CA91E2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:19 +0000 (UTC)
X-FDA: 85565370198.21.92FA211
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	by imf22.hostedemail.com (Postfix) with ESMTP id C0C0AC0007
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:17 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MGkKyQw3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.134 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795437;
	b=Tv2NPX/XfC2CSzTGi5fO1sI/lf4D0KyxmQgyIgBgyjWfQqP+deNqyNNuq9zFhIZylOK5Wo
	S/34hLR3B5toPH3kZpmgrdbWAtcFiKnsdiASZQrENZgpjZBUosHwQskcuu1rxZ07HAaWNW
	6r3WFoGg4FnCtTdoBJRf2FbHU3Wy0CM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
	b=duUchKVqauPu/xzObNCCD9nlTb9+eucW4jpHOteKuNDoZkCpkv0yh56x5ful8mUVJ7gP9a
	fSXgszJAWyHzHcFz2alz8KcSFY9l3DuBm28ss39mMpFOwdBzvZpvXcGN06/Kz5P/vPrwgL
	udRI2FxXyCPH+dRdLuW/KEeyD9BVHTs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MGkKyQw3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.134 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-681f6965f59so73625d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795437; x=1798400237; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=MGkKyQw3o/sVfNKSG4xdsdUiwCh6BBkAY31R8cxg8jbcjIAsqJfzkWN6RdptZ4sjEQ
         y9WslCB9SE0V7Ae0QWVHD1ocorU94boCunN43Rg0blWCHxqbLrfiPXUNwrrdLjMPxkaA
         Bv8VLgm1+yNDv1Fk+OmtRAZFCsIFKEXJ5hFpMd64fPyUPWRWE3Ac6U2aLXefKt4vCFS9
         yLEIAcFBqlPcvq8/WV3mYgYUb0d+e+Mtdwxye/w8kBInsLmPMt8vT4aj0SIbaH/WC36d
         GDZSywVzyErlQn/BjH9BZ80ewFBlwCuhaQi9vZBsZfcT/scaHvO6ONeQCTF2015PG48j
         orIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795437; x=1798400237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=prn4s8p16iAGBev9Ue49eaNXoKppQMfQDw4FJPV3f8A=;
        b=1uZ7bngMxCkHTLi+xDOwD7MyvggZxGYDPEKcgeqZy3V6iFuh8ONC8orHEybOaNP9VJ
         3cvVhS/m7k8ENbhBuqlXuoF/C2A6a6N8i+dG/6pouNyDQEdhOekiG+kVlLB9s57EdLXY
         HzvNiZ3aspjj/+rJhz9+FUX0zVAwn5eKxpdAzBF1A6/a11qZAFwlGVZywSUEwchGFGt7
         UMiW4bukq85b+xhKGW8Kff0BxROzJPPM8L6nnN2t7+TCc4zzeKxXIIzvKoD+/x+4HCSi
         xu7e1pGsZMrAM26+UBCCNpu14GcgCZ8cE9agbgRk8iwoB2Yxv/BzVkhkEDOHtGQ71JeL
         6iDg==
X-Forwarded-Encrypted: i=1; AL+hErG8jGgY893cjNk3nEMnwRnO8BH4+HN6474+CuIXatgMp/yjhh7d3t6OgtC3nu+2CRCrzoSJ9vTgPw==@kvack.org
X-Gm-Message-State: AB4q+uEYfxWuh9FDS3Ennvln6SToYEV6UcPigJv2kOH70Xjfufw6vlo8
	AVNzHu7y5C5gt++5dDgt7YUttI4yf+9Nf61/X8IqT5MRmQ49dnKgpjc=
X-Gm-Gg: AZFdTZfrVdlsDr+KbiA9klMuJjPVUqQ3Ddai7Dg/wVwyvLOXkdK7ZG1Wo3PSvWqRv7J
	aJDV+yhVswa8grX+/fiWWgyf5xzAtV/IOSK7mei4c87Sh6TmltIosBwyrBxNvTbPv3/X2Gh7e4F
	mikLEBIOJ5u/dJr6aS+f7n6+IyAPGdj55bb9ClRSy3MeJvAicLT4JQrhhum+bkAEscoLwxadDnI
	bKa5UcdZ+neG6xiHbQxKGElVf4186+iY/cdwe0QCDuGH39ZwFdU7rRLlNit0Mph/WoCRgDX26Co
	89aZFRwGPMqB/r4NNrTP9oj3MiOnLkSDjPhh2tpHfQhSPE7VuPC9oVcxYST5Y6fydqp1iw2agQW
	JKL1WFBPk///76TcWu5hf9MauvQoGRh0qGkP2auAgqRDIaQfqaC4Shw8WCEcH8X2o1vbpBkW7Bz
	d6fD5WYIYNigU7ZdJcU3yg/s5y6l30gpVSU4HB/PW4C8hQ6ac/gzNG3x2MERVKZ7Xya3q7p+qvo
	LhaFsI5FSCIUF8857J+AsuMhLpvvcDOoJyd4h6J6P9wjRd7hQwxw8DSGc1vnwyvgNu8JbfcnhVv
	kRm+mtsaYS8Fg8S13CbzrdVL6/dnytJk8Nz06tNRY5A/E5hIx8KAh8n7AQesmTIKTvgdXRMKO/w
	8JY2977fuWvUJJ6+jYm+fBWssOAGeZIedHbmfYOaK
X-Received: by 2002:a05:690e:1090:10b0:680:490a:482 with SMTP id 956f58d0204a3-681d996a607mr907438d50.7.1797795436916;
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Sun, 20 Dec 2026 11:37:11 -0800
Message-ID: <20261220193713.65239-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fufc19k7ztc5qtmc4bbz19pz4as1xuyd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C0C0AC0007
X-HE-Tag: 1797795437-894862
X-HE-Meta: U2FsdGVkX18bR94oubWxF4mkOqOsoUohAuW5668NsCgume1f/EjvZ/pXVVUnD+ACixUszUawc3CCs+KXijbJk/QHrFvID8uFQev1JYyHrO0gDq9ofYxQJbuo+stB9GIqV2jnOE7svKECqVRPD8Sc+OQvj+kVtO8GZys40lG9sXZOOr2duti5tZ0kuS04c4uVP/4r3Mll3l84Ix2DkqHlFRpbCqmkzt2f+nhZqT/MjOXVKQWk/sZsrmZewmaGbiHBog8GRscfkO0Se0a4LrbYXp7buaKN/ewG7O1J8X0yagzySLlzJrCtasTgB9ExKa15/CkLJK9nz2BouIPCKYQtdDXFtu/wDKc0EyvbdxymMo0dzCpUlSTJmOr0iUNjBI6Kk/qT+xZ7OuZBHT3/s9eUrs2pYNLGaPSW+k2hwO10iPSdeI/r1ZwE6dSxdFQZRns+29MSRTGHYO8TblS1zkug6nayth04LyVAoC07GDkVZPZzkP7WiEDC9wST72Z3pObL1uVgUghMeLAwimmRnsMu7L5hKjXA2chU3jurdnmD5XP0Vkm8XsY7XqtnU9rGW5LXvhH2zEc8DmGm3dF4n4wGIs1/3ErDp55KQGa3W0f9Vf21nH+CtSsArqIo4TWHEJ5XJfVp/djzFfjk+aS2TjKzx+WIYUVkOaVAEsY1ROhxm3AS2WQ/N4k0grCf8WceBMdygikbbc5h91dM/ZgOcgYO21ZN+wjdhVB0JyWYRgXGNw/UVv6bf8xNc9moRB2iQO8SdVSmn9lsZDQnwE40rFTPJFdggbLPT3c/6NsxbLXj4HRstW7JIYfJpBVTLFAACB22/7f5AxbjtAJPMgyhQa6yxh0Pp1ekDWc2QuOSRZyztZDuHM2tVGQPonIkYdbERArwm9skTHyUuPbcOpFzHXUI1/qqnYcEep2vs8MKpGWly/1HiaZ/OkQ0md7ROH1B2rjDr5wAId6dVj3VF0aOGK1
 jOjkPU76
 06lvWbCFjvBoZ83bftRlhciRj3jtkvAjY0WqR1fM1MhRBajU/XOck8iqQQVfLpa94zedU250yQBTMeR2TNkxW2DpdnfKbn41SUFVjuwyUS6FLB+Ltjzi5IytZVVkZEPINH/JDwD8yifDTRX0GgnM7gXoxNOi4GL3dGw0tlio9g1KfcVknVMuKGGIIEhn+lGKBzhjLfHVfoyjBtO7GYbWxZLhPzDqpQ3HnleV/zIwq8OnFmoPPq5wGE/bM91IaxwXkZ4UZx2E66LZpQI+FnWihty9wUqmcCojcldGZjV7fisuQIILGUXTyFVT9IvRGVITH9Ue0dIa3/yXfHeQGkyzK+7KyJCDcg9wUGljWE8XombigtLVYQZbHGXIbP2E0tNiyRE2Rht/fQ3DaEJGYCFHJwwhUw+qCzZgyDAyZ3ey8dwiwCtKEp4vIWNW+4DRhkhaP7VQQg68mA28AKHXg7vmVoU1AMzX+/aT79il2V43KSxoK3x5pNj82nGvpk2ff0YsDmeM25zPacBoTLrHnOBWf0Zj6g15oCKmVBprTJUX4qoo9bihBPmHPMxiMowlNAhPCVOCoTuLfJiT8yyJG9fIzxGqY5JGaWSNtO3Su+MPnHEcYE/RNp0UXmlo3rhn5yB7l5qLTj00Um0Vxpwo6++nnCQI/LO8dHvxxjEZKUZbi26hOdcE54z/+7x3pqAm1MBzP94Z14EsIJdT3LWPKxBxwOxDmTeUP1JdjOkO2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series factors the report queue helpers behind an
explicit queue argument. KUnit tests can then exercise a
private queue without disturbing live producers.

A v2 was prepared but not posted, so the changes below
are listed from v1:
- Drop the nr_dropped ABI. User-space producers receive
  -EBUSY and can count failed submissions themselves.
- Drop empty and inverted range rejection. Input
  validation remains the producer's responsibility.
- Rename the helpers to damon_submit_report_to() and
  damon_report_exist_in(), as suggested in review.
- Trim the KUnit tests to queue behavior, including the
  held-lock -EBUSY case, and use plain tabs.

This series is based on damon/next. It should be applied
before the hardware-sampled producer RFC, which extends
these explicit-queue helpers with producer matching and
replaces damon_report_exist() with
damon_report_exist_for_producer().

Ravi Jonnalagadda (2):
  mm/damon: factor report queue helpers behind an explicit queue
    argument
  mm/damon: add KUnit tests for report queue behavior

 mm/damon/core.c             | 48 ++++++++++++++++++++++---------------
 mm/damon/tests/core-kunit.h | 44 ++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+), 19 deletions(-)


