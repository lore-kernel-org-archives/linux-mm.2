Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A30C1606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nx4djRiZ
Received: by kanga.kvack.org (Postfix)
	id BBCA36B05B4; Fri, 11 Dec 2026 14:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B951F6B05B7; Fri, 11 Dec 2026 14:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAA326B05B8; Fri, 11 Dec 2026 14:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7C7336B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:02:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CEA1BA0BAB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:17 +0000 (UTC)
X-FDA: 85532622714.19.5D47C73
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf10.hostedemail.com (Postfix) with ESMTP id EE305C0018
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:02:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Nx4djRiZ;
	spf=pass (imf10.hostedemail.com: domain of 3tkgcawUKCBkEIDH75DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3tkgcawUKCBkEIDH75DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015736;
	b=NqYJdYT1d4Lgkr4N6lamqHv9pE6wNZfg6CXgM44z16piX3/VbWKsM4q4sOonbkQdfvq7/9
	IEBAz5qqic5VfbOVyKzmHZEufpCa/ts8MGvtXinaB4ambLuCPjnzZF/rVjJCcNPuAJbg8a
	mg6sczg64RH23isjPElzDs+OQPnaA+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
	b=DH8lb2Wj/KCN9SEPzkjQ1phaoh9k7O24V154uCcHdpSeMVSuZrEX5gnt+83KhFpw2cmgyg
	5YkscrR97vg52GvbSwweKwEjZKi1ElHGw81T92Fu9K2rtXocoDfWZjASJG0nlI1YcHiRiz
	90dNxgTQgChtalvWzQOE9SKYDb2MZXs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Nx4djRiZ;
	spf=pass (imf10.hostedemail.com: domain of 3tkgcawUKCBkEIDH75DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3tkgcawUKCBkEIDH75DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c525e30e645so82240466b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015734; x=1797620534; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=Nx4djRiZxdKkaU2pnEn0TEp+udqDcA198S9XXeRZDyfEg3fldssIsuHnqO2T+WS72Q
         yB/fAoJVmFVaaVkk8J3qozs2RwAal155yoPY6Olkx9oxBS3fmAAI1tAgy372vl52Bv8R
         cCqskz23L2beOUGyCCP1Bkl902Q7yPTtOuuW8mpLCYP3fUWMCTTlezSkJFQU7021ePG6
         IYuj1AraXz5XdQ2YdvCrwC76n6n71Q9B+Gi1HuninPq4d2ddtPfbZ/DtktDL5f38AErM
         MgxwQzR/MYYHhmNwa6bVX5rRMnMkCK4+KSqr1Q1q4h6mAmgis1dRxr0tl6UOgyKbLNIY
         Exig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015734; x=1797620534;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=o0EeiUC+N6YXpFGJ/zfdWmxwc+8LSyUczAp9X1eQXMhLnrUI7QXgjxUL+EKNHMzUtP
         RVLe4tshchGmW2MuGhixFU1ivP+CYMAKwIePktaQpJs4muS0amDqwY6j8NIZD0Bg2IB9
         6YnrjbVSbx6U2E3wprKdZ6NdfMu9b/lPkugzpVE5oOPbM2agXBsCvVjFpPFgO4vB3oxT
         nUMmbucLGYVYcJNt0qmVIEiMvE3jU0VTLnlgXK7fn7lrM8sybQPfkMvbw5LTs5lxNlw3
         u/CMcij11r4ag54s/DRv2qByOXmXeIW79qxGByZ+CUJRGEayU8rMAYhA54UhaHHiRuph
         CzlA==
X-Forwarded-Encrypted: i=1; AL+hErHmJQfJZM0qSl9qdMtX+biVALbkoExPeCSkA1h1kWIniFUHlKcMCThvwU8aQoVmch6Ew0mmKKDedA==@kvack.org
X-Gm-Message-State: AB4q+uFp77RaFS7ZYhTqELjC9yoB/I0YKqIk5u6HVqkZMVpzaVw0OxMF
	EbITGAr2gki6D50yUuzfzvg/i27IVAa8SDO0K7o1hqsFqtEeLhisWXpCbFUw/gkY3YBXPqtC2uA
	dSQ==
X-Received: from ejcdi10.prod.google.com ([2002:a17:906:730a:b0:c55:88b4:9956])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3f28:b0:c51:8c15:7eba
 with SMTP id a640c23a62f3a-c55d10f84cemr277241566b.16.1797015734088; Fri, 11
 Dec 2026 11:02:14 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:41 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJVIHGsC/x2MQQqAMAzAviI9W9gKivgV8TC3qkWZsoEIY3+3e
 AwhKZA5CWcYmwKJH8lyRQXbNuB3FzdGCcpAhnpLZsDDZRdxlRefxO48L482LOwNUTC2Aw3vxOr /6TTX+gEYwXHvZAAAAA==
X-Change-Id: 20261208-kasan-fix-vrealloc-1dbec022d015
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
Subject: [PATCH 0/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8xfpqg3wnoyrqwsp9yceg9p3bmfnsfdb
X-Rspam-User:
X-Rspamd-Queue-Id: EE305C0018
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797015735-600333
X-HE-Meta: U2FsdGVkX1+1aXaSHYOCz3i3b6JgxPxN8dz4F+ilvEYktcRc9QTN18DzvMlmETdx6QhIIN4m4eG5d+VhMoAwBVWjl98Ah/hmdOcBHV9BO8/MOxtksvZrQ+zAJ4nUjgYtDqdjlbDLAxbnQR8VDp2Wd4kS2SSF21qJTiPyZuT/WsfbYm/jvuVplJwipSUwPtAacRyrTVgxNZ4zX6AfoT8PjPKGKsMK5AVxO7bfnb8qb+7CeYHdfIjDdv7AFtzntcfb8iuhLiBXL1S14xxsZH0e+YjyGbnFwuRiTMuLEQVuUgJakOafYW9Kl3jPdqkVNljsPbBmzLw+6ZZMywJ7IUEkI0h43CkvjobCMJlnjW8zI8QVxhT9RG6US1jArIJB1MDD4EVozqPjoPTeM9Xh8KdfRsfVDT2FJpkLWFl/1shNYZt2cVoTWf0gqaCKl5jg+Nlt5975V0mfi1jYq15wLcEXsw2FTX4IHZVy4csVBCwfrzl+x3BSYcS5qPB1lUx+6EEip9oGeiKtOOKx7JGBExaE13gy/HFDch9pBG+7MlaEclZuLsWIkf+n7illVI1fAeFzAOAtdXA9fn4FnFzx3YzCyLjJUuVpDSpnzSseWZNaVW9qHZOHFsvaqkSRcryQIFN8dyAQ8RECXuuInwz7mf/JuK1v8c4hhWfTcY2dQjtJouQpWklCahtQMFy7qeSQqdxClGznodX1xoCyqvHwWMifKEQIJjUbD1Qti3tbCnUKNxzaP4W6iBnaAI90DUYlBZD+M0CyZW/wmDH0NSQT2D/z88quM5e6GoMmtQzUc81AW+OOslhVptD5wWoAS4ZHNi5CzU0cCleLauVkGytdmhjmpxH5c0eqlRQB6m8jlBBxBUZ/EKIkKF0cKYKheD4dql8vGTfQiIvQSZ9HSGuaeBAX40ajwlfq37viLYRqWN9eI8HidC1IQ5R8hcM1Lul5ho+3w5jLqX8E5/ZMu4YuFiO
 GIXBUes4
 WILBpXcR/7M0XjF/rActjXJ3KllbJXcz/4c0Sz4DEzikjzZWBtiCPtJmKusWiEkfMZd+QyJZdGXOtSwUmwaVpmyZg+H43XITLWCI7Fh+Zou5yOmTbDaFN4zNv7LvZ//0wX6ltRNmN1EYShUqJphGmRzVewNi0m4ioL6/zcX586tUdKVkmk/DlJ8iw9NxPYii3FZKCvYmKqnf+S18Y0w7D3d4a/nDOlETSHz97+c3D4crflP7nAlA5jJ2RS/DzzQmQx7hfZbY125yExLHiBlL//wdi0or7/krn3vEma/1KvAuKi0+bLDN+153twMRZJapo1F/C5F9PQ/KynuF4jnquJQiaJjVPjW5qH8/XFfIkC8bTRFq2ffdLt5kmXd9k8RqgTATxW1qqPnpMAaeB1qpgMBl1jEsLoqBdDjwzCUx3lLxI8gogynvjEbLDZ0HDKAWPo9NqKYB3v6SRwTJBSW8bra8vHoVHi2j1wc9NFXOEqDu7XbvcO1VUDeS4PGnTkDSsbaNUxU8Y9BG4z1PMx8SRuM8PcklZEAqem7sqYlVJSgiYttafObFNu6xCMR7ClleHLs/935m1HVVKK1r1Iby459NLGq12z2ZYMkcig8FgYc5lEwqMcdXzOwWf6JmhEiTeZnC4Y40fTM6p8ZF3NxwEqfPSqkIwJIXRDjUpGE50Wa8EtiC9tgA95LzUF8biT67mGTfaBUVOV2T1eE4c9ryduFNnSyTn8+ZCucUyaMZEEXwYszch0RyEne2fJAYtXU+CdarUEq08zYfh9ih95EoDr0AMAE8zBYAKGZu7LAmaTxP5GIj9L+zT9P2t4eygacQXB4fP/FOGzynqCazAYtjlyl+a9uQx7EgWZnmIGR8WZk2R9HhdnDTUXQbwWU9fE7zyTAe5B7gXp9hUq3mWWRJRIx04ig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on mm-unstable @ commit 6e0881316159)

This series is a minimal 2-patch refactor + fix for a bug in KASAN_HW_TAGS
which fails to poison the shrunk part of vmalloc() during vrealloc();
see the fix for more details.

The issue can be reproduced with existing KUnit tests on an MTE-capable
platform, with an IS_ENABLED(CONFIG_KASAN_HW_TAGS) kernel booted with

    kasan.mode=3Dsync
    kasan.vmalloc=3Don
    kunit.filter_glob=3Dkasan.vmalloc_oob

Before this series:

  # vmalloc_oob: EXPECTATION FAILED at mm/kasan/kasan_test_c.c:2029
  not ok 1 vmalloc_oob

After this series:

  ok 1 vmalloc_oob

---
Pierre-Cl=C3=A9ment Tosi (2):
      kasan: pass struct vm_struct to kasan_vrealloc()
      kasan: hw_tags: fix shrunk vrealloc() poisoning

 include/linux/kasan.h | 16 ++++++++--------
 mm/kasan/common.c     | 26 ++++++++++++++++++++++++--
 mm/vmalloc.c          |  4 ++--
 3 files changed, 34 insertions(+), 12 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261208-kasan-fix-vrealloc-1dbec022d015

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


