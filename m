Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94818606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fukltexJ
Received: by kanga.kvack.org (Postfix)
	id 551D96B05B8; Fri, 11 Dec 2026 14:02:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 504E06B05B9; Fri, 11 Dec 2026 14:02:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CCA16B05BA; Fri, 11 Dec 2026 14:02:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B1D16B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:02:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E99D31A0648
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:19 +0000 (UTC)
X-FDA: 85532622798.28.815D268
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf08.hostedemail.com (Postfix) with ESMTP id 265CB160018
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:18 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fukltexJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3uEgcawUKCBsGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3uEgcawUKCBsGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015738;
	b=ZEE2W0TmNYmkBMmENceoSVvm9VfMOJfDMaFJzoU9X9bFH7pbMpC6q8xl9ZWh9nn3Fi8TAP
	hYdX7810MGdVhu9lO/UbQIMW4GFLTsbNL7AC8I3F4pLgGVY3qsOuq0mXHbTbQO93Zc8SSr
	gE3yC3t4npTqJ9Yg9el5ewhYMnSYvKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
	b=kkUB36KiTCKYQNk+F0HwzOP3MZAv6tE96p5mIUfQmHWKOqVgobrS0W2mr1uTdO+IeCG9BL
	6p68154x0k7D+FgUOzXuEnxHX4wGnstnS7ovA+7FmwxLtfnaDjwFEGzZ97ZxKVfZBFSRCw
	8GFLjsbde6adhl93GlSHzL3Gb1+djww=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fukltexJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3uEgcawUKCBsGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3uEgcawUKCBsGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5269b18f50so113331066b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015737; x=1797620537; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=fukltexJPqwbInz7dKRDVXBTIJFr3xqleyM9Yrl9g6ztp/1VgqiarC2OQAivcHkkXm
         xhPU3HJbi01Q6mFrsjBlctXyyjam7X2X+I5q24Mzxk6XhcRkIyOqU/Uh1N1b0/dO18jK
         LPYdB/W5See8DxeJQoF9IhB5B+uNMpjrao1Wk4Mh5MNwkER3s0qGCjYYV1NofSOFaSVY
         E1TSHMwhCma+olTJixi+U1n/fQrZgDGWt0QBclOhGEEe7fB3fKGVErGw8Ai7yaRgCfZ0
         0JyMPM+4VyDaN9RrowRe9riyOz1KIqNcLRBeW8k5Dqi2A1CeK/3m4nQn+nyGB1sjtlSY
         9Kfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015737; x=1797620537;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=NyyOBpD4ljbMncLQDzJrdIddE5nl5vzmLCF1dWzfkeLYXJ35VKqdaQ52rIyJoy318u
         TCamM4a/GJdpq/Mka+EC/Mpd2zycjSvJJOnSrtpqSAEmKGgjy0KmmnSKs8Rpk/3JTvXY
         6O3EnYc6BqKy7kBJzO6IlrYJUJErix+FqHc5WGL4JorzFS8prHu6ZrMjsTmdE02oAdE0
         YPxB2AX6d5DxU31lMkbOjL0hTGKOwyCbFCFWfkDBs7++5nFvxIe2NIjgg6X9Ux8Y04PA
         OI8pOtt6Z/Je249hrfA/WNDYfpw0wVd17uqrk/M00a+7fNtvGq0dIPJyiYMHn/6IvidC
         DLiA==
X-Forwarded-Encrypted: i=1; AL+hErHaeuiMaULOZ7UT91D0JzRAdoj1N55ZWqawmhfPP4GIpnIwp9Wc9s6F1rdbnobljXA/jb2qL73O0w==@kvack.org
X-Gm-Message-State: APuU4Z/IG7+2ojs/LO/NbRHXE345rZItVVITFkSVvK2HdxS7FbgvdU+4
	XqQIjsq4/NrYG4gL0bwDXnHBewRlpajqDenQh+kOpIhl4grVYmu0webIeEwq+Wc+5yeOMz2so62
	4Bg==
X-Received: from ejpg1.prod.google.com ([2002:a17:906:7c41:b0:c55:9076:da8a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7281:b0:c52:5d38:c205
 with SMTP id a640c23a62f3a-c55d11ff86dmr313341166b.35.1797015736544; Fri, 11
 Dec 2026 11:02:16 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:43 +0100
In-Reply-To: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-2-609635090743@google.com>
Subject: [PATCH 2/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1a9nyax4xxarot4bybu49k3ycokgf6np
X-Rspamd-Queue-Id: 265CB160018
X-HE-Tag: 1797015738-793372
X-HE-Meta: U2FsdGVkX19iMsKCPz1Izk4Y2HMo2DZcPJBi2212p76Yk82xF5lpArS658VEsLKe/WOv/5ejb25liIyNC4ETELBO1Y5iQfSE3jojFqOjvfGI+0YOwRYyObe+NS3/4Opc4pSIhzCNyXQ7f0L8i3Q0sxJJMOqLOOF4inJJUwuf2Rz7lH6x/XUGQ+PrR3kT+MlUrG8x1QM1yIdlxwByxs5EKBHmXCAUNDBgoiQpMzaKPM4TYupkODE+cRpzjwwhqNtBnv1uJhHkyk7p5tMxblibXyd91ha+7RcyzGFRkHIefnkk34qD0VHGKeAdA/N0XA7xzZ6vCdDY1Lhr9ziqvTNFwA2cRixlco9oYBh+f7tgLWemZ9jMr+q2NPzWFkkkDsOWiXFK9RwqLTbW2JMBna3CT8heBHElTPMa9xelQk9ibsyzWkBha3j9uhEZjfbSdjCxnSQf8iUF3iduSubMuVWpjlcQsTaBBymw/6RO4jU59ryv8XAL6kEtv8ez86e6ch5DpiHUZFa2T9IoZu5BYuaekKCxwsEa4v5hXFLl8g5KZQCcTUKPQRF9NPHifxQXNPbzIib0aGob9dSGKwUtN6/91c0jVyXBfvI4k6z5FAzs5gs+DQvc/uMg8cVewd8wTCRVvPQp40ia26ukKQhrhyxsvec/AP8RrP3E/Ko9hIzjI8afFQj57IjKNny/l6LfL1kgIKCdGQbYdX6iOgRRt8308GgMNlcx3iZ9+YTQF1KS92O9Dxoo3p9pqFUtvtIzSDIS8x9cXpL6g8tcVtTKfeCE+mVIPrZOAADBwFgmNsMvo9bhOkPsnm5nfys4XUe14NO4viT0FP384giQxGRuqEfhS+9WnNwuL0dos12YbIMLmBB0xbB1u7jOghm20Rg6a7PzJVmmki2ZqVL/I1P7yBhSWT+XBK2f558tB+AO+tgl/zxZciE61xnIpd8QpVHBp5/KLU+ncjqqfRE80b6KHkC
 nKSfafsV
 Q5iqptFekdf8FewbDbm7d7TZEhUvf0xzJMoKGCgKzvgn5IdLYNbnIozBRwfRBLR7yqXQRLzrurasx0jsjhV5qnEQQ9uWMZsByciFQwGFcUZOdrUPA+s6HbtiWqWJqn1wukOVC+bWmDmWF7p/c8fmfCXyXX9p5OuDOnfN+x7iHtJB1pL8lRtAw95YLtJMeUFpHfm+RveR5/R7N7Qw26dyx73vs+JAlzgzDipkNDJ/ueLk07JqBR1/Sip1P+wJEhpgkwiadEhkugMMV8UJfPxdSTuo7huHaaeuMZQNfw4DUsH4x5/UvSzFz1x6+XD/zvEc7v1FiuRUlu7+atj/PJrglx/J/BkRgG01WzVy4ugljkanCnpLlq8VNuWTT2vJIcu9pHe1uLTBFSQegSr1hZbKA+EHeVH97qKFDSo9/9ptGrciPtHeYROxBKcdiUgraKYZZAahf9o6hOqCWUw1YJjY3xgbt9iUFWWN7frT7hC6w5odT7CYhE4ui3PM/cL48Jt33Fsf4sadpvBflzo78b3tJ6/NH0CVnkktg/JDldqRj6XPp96+Q37GahK6P1ru76ldg9Gx7CfT0I8S9mjDCS4alza7mT1J+tDp0S4UX572jGK10trYT42IE4CucATjzAlHnREeOPAKRawI52/lBLcDypIFFuODhcGD+nEoi9kvp5ICsLvwxuKoLmx7PlIHnns8F5oyyLRZ2xQ99lqn1S27cS3ONFcpsiQXs9a+y0EP3Or1lzXOHFks9giD/iQyGlQtcwUOf2T17oLM9X/njcWNLqifiWCrO6EeFktsFjsyjfTSHbbIv4bznz2b4jQ8BL7lsNzmNWRpYLmmQNGIOcIu0OCLUYZCjfEcXWxUuHzTkxJes5T4gHOfqov9/irG25XwbqjRXPOAjtgG4W/peF9BUzknjCgbiGHFSc1chAgoNXiF18/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When vrealloc() shrinks an allocation, __kasan_vrealloc() poisons the
freed tail with __kasan_poison_vmalloc(). Since that is an empty stub
under HW_TAGS, the tail doesn't actually get poisoned. This misses OOBs
and causes the vmalloc_oob KUnit test to fail on shrunk buffers.

Since page_alloc poisons the backing physical pages once they are
unmapped from the vmalloc area (which is why __kasan_poison_vmalloc() is
empty), __kasan_vrealloc() only needs to re-poison the uppermost
remaining page, hence rounding poison_end.

Therefore, under HW_TAGS and vmalloc KASAN, use kasan_poison() on the
still-mapped shrunk granules directly in __kasan_vrealloc(), when the
allocation actually carries a vmalloc tag.

Fixes: d699440f58ce ("mm: fix vrealloc()'s KASAN poisoning logic")
Fixes: 9b47d4eea3f7 ("mm/kasan: fix KASAN poisoning in vrealloc()")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 9b56bb69d0a8..4fa5a6f439d7 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -627,6 +627,26 @@ void __kasan_vrealloc(const void *addr, const struct v=
m_struct *vm,
 	unsigned long old_size =3D vm->requested_size;
=20
 	if (new_size < old_size) {
+		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
+			unsigned long poison_start, poison_end;
+
+			if (!kasan_vmalloc_enabled())
+				return;
+			if (!(vm->flags & VM_ALLOC))
+				return;
+			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+				return;
+
+			poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
+			poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
+					 vm->nr_pages << PAGE_SHIFT);
+			if (poison_start < poison_end)
+				kasan_poison(addr + poison_start,
+					     poison_end - poison_start,
+					     KASAN_TAG_INVALID, false);
+			return;
+		}
+
 		kasan_poison_last_granule(addr, new_size);
=20
 		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);

--=20
2.56.1.987.g2ec0ab4260-goog


