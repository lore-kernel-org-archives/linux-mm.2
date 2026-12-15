Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26502606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nk1w/VfA
Received: by kanga.kvack.org (Postfix)
	id 1221C6B00EF; Tue, 15 Dec 2026 12:17:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AC816B05B1; Tue, 15 Dec 2026 12:17:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB4E56B05B2; Tue, 15 Dec 2026 12:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B6BE96B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:17:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2B7F8160782
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:17:01 +0000 (UTC)
X-FDA: 85546872642.09.D8E0F8E
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf07.hostedemail.com (Postfix) with ESMTP id BF70A4001A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:16:58 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="nk1w/VfA";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797355018;
	b=U/xeL3WLMK2OcnXj5gzQeZ0ESdNtEs6s60Q0RvD5VPanxsuaIlnM6Q6vCU/QUQc4FNyrYi
	sCybN0oagoMTzu5aSv0Qg8sGFzyKDjSRXDTYc5JgUWdcL6sB0JnUQ3csrTZg47bckFkxOB
	5LekqTcoOSOXVngqKgD9nahF09nHOYs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797355018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
	b=Ij9vqQy093jtU269qgGW/ANeddXtU80Q7luH+Q/9BvoVBHOeHk67AHTCEVLkv/wm3goJvh
	hNE5naH0Nhg+EcK/+05tBVsjfFuBj0+t8nB8dJpc9Vl+qDul2ROUv/jaEBOdnsNWaoA+WC
	OKdOcDsZR5FoQTHgFKlUidiJb0R5KAU=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="nk1w/VfA";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of glider@google.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so1323325c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:16:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797355017; cv=none;
        d=google.com; s=arc-20260327;
        b=B5LbIB3HHRgTLzyrWG96+YxJbqGEbn3gC0z0M2JmO3CCr98FBKHe3ZkdPA9XXgIEOT
         bdvCyynGtcJp+lwFNRlJfjoA3HTS9nXy6A7WZ5AOdKVg2ED+nA1bugUqVpJbydLWQ3K8
         EHLlezg4Hu2bbw+IOh+YCr5m5p5YCq8E7P94ExBAx2FmUvBxMHyNxpWe+E5N+hLSPpHm
         Y+829BuIQLXYTfKioIUj6eJ5cabvLpsgH3VyDUI4R1lSijuWG0h5nr8IkeRwWgCtEiYq
         YyYS/7gmQfuHLYZMAbNcYCVo4FwVOePgire/e2Cd3F1zniIAfPMF5l+uE7cg4P+qG/ox
         ggug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        fh=dPvQKLm8p8PwMHPjj4z2/8M/AgwhjjdsLGwN/XoXX5Q=;
        b=JkMtEyppcJyYmw5UwkRT7d8iGXXgUcBPXcNQ5yNeFJQi7D5O/D0WT9JzqBX50fJrea
         XztwssihXCJL/FeRYqIOBozpEJlq7k6wfFUENSXEBwr629Ufu4X9MHyy5AKfiHkA5h4M
         Q9LqJSRD9nwiTPcnQIyWecFccipYk/vLHY3cv9JscapcToMXW1f7Yxu7kJJ/4PRBxBy1
         CF1+FIdZdavbpZFCB+d6EdY0E9E9o6p1Hp/P7N/0/A5QS9DnD8rs1HNcYmY2YItKLUYa
         rhpVDNuvsSys8SYBWC4KRPWMqwx1xV2bXzhVssdO+OQudbnyRu2Ryaw1bxP8fI7gkbgk
         Oq5g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797355017; x=1797959817; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        b=nk1w/VfA4Y/p1RYLi5F/9PuSi4bQ9beA/GkgYpK6DujY/TiOBfMC9l6Q2b8MAfl3MD
         S1kaFEBRziNPkgoWBEjwY1FEdIbDy1UCe/yLE4zgYksiiKiKY78yTvQGXe0UYqgEH8pl
         IUR02HYoZideSeyc79QQDMpJ1R63c4DPyA7IOKZVFVFBjjtlbjFWXTv31l/A3n6jheT4
         LyWufBf6XQYrK6b4ECuTiRw8dPWmT4mtWaJb5Zf9+pWI9AaBzZMm7I8M6yC9P4z1P7l8
         2SvixEgrszq7gS0IO+1AXAw3Ec7xSV465sw2T22zuAt6x2ZWeywFfe946zxRJ2dgfEQZ
         s8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355017; x=1797959817;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        b=QvykQh627yBkfg4OUOKmWZ1/I3zm/SzcPp1DLMprwBTZMynRuardfFVYnUi0C9As8s
         Qq5GhTRAfzIU6sufp6/aFk8m9UXFoPB8QXaBPtIMtpboknXEMeU3IfKk5vEoHJdRGdRg
         04b5KpTfIjete0cmuBluY73yDyTYLadZrl/GrpoLrql5CFM/y12b4e7EUYwn+qeMjbUF
         8hLrCWz0jW5L1RTgrT9BlG/NaCA4LeRCSRRaFV7R29k52dwb3XT6eqc+fBancViHmKmA
         AAOAzF6En2hI1vCAHoN/xTIs+EvVQynDkTMR02x/KKduevKPWMnjkcM++0MA5N5upIcu
         zOYA==
X-Forwarded-Encrypted: i=1; AL+hErGxnqcg5Qk94MzrstGmzA2fzVTvBW6knRxDmQi6iz/4G3b3fMnqicUUjtHCTtRBCqyO1o3raa0IZg==@kvack.org
X-Gm-Message-State: AB4q+uGBu1GtDRn4Gm676D6yZK14NlK4+pJSxWOrF1XWS2AXPpLtXTjR
	PlGdwB4DWrhYwZQrGV7XDeaY3jj8Sp8Iep9l7r9XoAK5GQQkdcPuyM4s0eslQoxlJ4a5iORmgGq
	EG/AY1UrkRfgtoWqyx+nb9OCAQjKuSdBQs9eHRSHh
X-Gm-Gg: AZFdTZfKWpk/OlSO7CGq0q4Q8PRAzJoym2nhqD6JRcE/mZGU8sYCpH+3FISZ1xHXHHE
	ArWcPFe8cRinJA6kJGdFwEbSkmdN5XMxWNS/qmfnqNR5phehnRFea1i8bzNZ4ROP3uekDjfz1jB
	15c0Dgo1DZyel2uumsY/1x2Zs1phkCMefEtghHRZ7/cnv/pz8BYfjeBgfdwvBjFlbsdoLaTzUQ9
	hGMFpAhXg9VpcavffUFZLFr0/PQfK99IItw2hKoPEFa+bWVG8b4rHac2EqTgPrMwFlUqVVsvOSb
	pgYOUXTfuteBSDk7Jqqnt4HLZz3RNULgsPjj4DQnLyC+wWb32stGlrbY/25StzY++seOac1IZO1
	88MhRlpo9eu7SVQs9FZzK5akuJiU1aLq2JPUeY7UpMu+vvYm5UKWUUGbg7Zwioe7H8kePAAqZNS
	TSHLEkTBRO0hPU
X-Received: by 2002:a05:7022:b19f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b85bfa2359mr100901c88.16.1797355016504; Tue, 15 Dec 2026
 09:16:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-5-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-5-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 18:16:19 +0100
X-Gm-Features: Aa3M54r3dfo7-MvqmdLYREZjOG4QDMtpksyO75Lw2xdVD_7NYVG9AX8e4Q7dLuw
Message-ID: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin reports
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BF70A4001A
X-Rspam-User:
X-Stat-Signature: np4ebknkuk8wo16tmcf83ona4i4jzgu5
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797355018-247041
X-HE-Meta: U2FsdGVkX1+nwzBe6udYlLvJsBdPO4SyIIyjy1jGbyDnzvL7iJW7JrSxwEpUdk/XTJWUNBAn6KKwAcKrF2OyY1Ud+ZjioK5Ej8iNrcaUcQoCaUtnR7VIclWRIGwIId1XmgcjAN0grFqjqA4bbc7OTBt7WQtULwEWJ54WptUkD342/pXpLeJldT/hPV9Xpcae/tDWZcqgdoKHgAccL0KXRiPiQFpDNlRjJlsoHa5N4/BfT/wGWBhqttJkc0bh1waiAkw+FcGoQGysvFEgH5i5UcA5SmcHPptjE/XUV0RkFcRFsM0hjyXRhyn8LQ8ALdAzWMbTB4Bcba/PdrukJxnlVMeDRUkvxpM5jS0h9DHn7Cnv1t8k7qyTh+yK3e5a/x0cytxeO+sDRoA2U7ubr+Qk3lz8H7XqHMQfdebjYDdJTU5Dyl0zHFHD6rH7Wn1YDUkPkKrJgEgXjJYdc5nPco/z5mygNdSO++xVZYlNnOlSnd3GWpnBD6M37bzXwsp+aViZ4zsRh/16dLWFxNWdCVJ7p8AwogPGmwUwDNqOl5ZHhUQGtd6o2Vq5WvXMi3QhqHRWYQTloIXCDFIQ7fyfC365JuJ4cMSpi4VYHvMJzie66GEFQL0alkShyVVJ6s9H5eLBqDjSTaGIuoBNjfNoWrUKANoCJlBpJIPqzJ9PUQGxdqgTaTxchu0/xxIUzsC+fMjo2TOXTgDzxDi4wxwy+9TGfJqTHrRgX3sOeRlo5CWwIeZ5JAc5NE8OotDL5DhO0YI5O+6psgUqbWuqAXGBgBPjO1aHNKn/cmpFNLPONcZB6EMI1AJVZ/6eHgCbu0PUO0TD5g4D67UWB5ssIwyR5MfUpr/Y9K2P9XB2qKzE5cJ7T1pMhYY28z1VfOlMjvMt2bCzySNsD2YEF4wIH5mCWw13lghJNgVvElTpllUE+dA9hDuh0WDpDVAoLmyVVLl7YEj4jhw4YP8hhq9j2DE7tBM
 2MMDy4EH
 il5rDlcUG7skYm0UqowHY1ESPobQ9eSnvN+yt6qqbc80InpDBqXB+wMvTGl/rp3X6g8G6KP2aGcJTcnXp0A87cOXVxCGCkbjgjJVH5J7EN/oMBpgE4h3Jp20TvKA5BFZRW5oVdnB9R16J6QsNop4d9MIkOX2Idi+NZB8jYh4JWbKzBwy9SSWQCKB+Kb4+2phEaCEoFBuX4bae6/huBLbcsbohIC2Ks9c+g789CRqq14qaeC26SUbvpZQbrsi8g4Ruc+76wSaIuSLMAYo/XieztBb6qeFshcULKd1wSOeWQgv1Bm1VLQBks4wWGWhMSXwXfGy+qBnEnSegdpSFqEslkduQMfXlpcNH+/sToeQioVWBHpT4sD0tDamk9nmKf6cG889UBRHnFD9K7LlBOgNEiMGZxoYoDpnWWd626p2AngYvJJVjNjUBKVX39Ix4/IfWtKbsn3xTonrvO7w+DldGJgQ8NDGySRN1d8MifseHHwXn6hTDJAqfujFqShOD3PApDMU43WY8zgNrVL7H5uNvW2zXJDFQdqDCd8E4X63lDOT6eWU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>
> Update test_stackdepot_roundtrip() to use caller-owned storage while
> retaining its frame-count and kmsan_check_memory() checks. This verifies
> that the copy-out API returns initialized entries to instrumented callers.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>


> -void kmsan_print_origin(depot_stack_handle_t origin)
> +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> +                                       unsigned long *entries)

Would it make sense to explicitly pass the number of entries here?

