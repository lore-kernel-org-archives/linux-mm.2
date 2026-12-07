Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 001BA606A33D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uaMNjWB7
Received: by kanga.kvack.org (Postfix)
	id 21D026B05B8; Mon,  7 Dec 2026 08:45:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F4CF6B05BA; Mon,  7 Dec 2026 08:45:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10A536B05BE; Mon,  7 Dec 2026 08:45:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE3C66B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:45:39 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EA7B6809B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:45:38 +0000 (UTC)
X-FDA: 85517309556.17.99395E1
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	by imf06.hostedemail.com (Postfix) with ESMTP id 092D5180011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:45:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=uaMNjWB7;
	spf=none (imf06.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.208.41) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651137;
	b=ePcQBpa49FXfcQx75p7XcY3l3wjTRmxTdYaI5b4bBGKpT/Vt3mZAYy0MM4eK8j6Qx2dwEu
	8gAFt0na38PNizVYXZtKBXQM5dmmG6mDuduEESLGVO7ZZTr6gEQZL8ayJQqtEDRiWdGJ9z
	P7/NWjf/obPmpiJBfnMPDIj6LTjUxds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
	b=5FAepUJIaYfIeh33tpANbTfZKKcLlO/zFiBG5jOzcpfRcAdP0ZAUSrw4QOQdCyJHxWW23l
	xcXlgs2nBvh4XnXgKdUD/NPsbgPIL7MigW29KNfDegBMf9EQdsDfTnjRFWR/URlQgL7MQK
	BxiyNemLBAdZ4donMBObdH0jMpkOWcc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=uaMNjWB7;
	spf=none (imf06.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.208.41) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so5029944a12.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796651135; x=1797255935; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
        b=uaMNjWB7jekxLDj3x4wKURfygGT5oaB73C2yqTMg0Bm2E5Ph8YM5ZlQWQmqN6VcRl8
         lPL8OaQi+O2Qba+288B4ydtvE+QC2AZ6hsd7cyqSlUMSsyYXCzyFWH44hrrW0Tv/0htL
         vRrpcL50/ShGc2Km2VeTyMINoMUoRtXTkwhSmMAVkZo7cevXTVTQq1rcQu4DPqhKZkt0
         t0vFAfDKBWRQ6e8eHIUaZQxjQZB5wTTAx5zcSZiIE50//m7k2HePaqd1ntlPTLb51zFa
         WeorJ5xAiI1laedNeQwTQqKjgAW3aP9rm0WG1Ng+mbgWsACYWGLxaC/oQBitpy/4kCZk
         /tag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651135; x=1797255935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
        b=GEVQNz7PqabNdCCs/Bq/xqAyTHLP39OyenQYlIphYv1BxXJcGrCIR4WNIFuvxbz/VB
         DbLqwiwgyrp1liOFr6sNXpHf5MD/hXzGk0OaonegdKGb1WRIIgsa3HiokD8C2WKkWsoI
         VFE0XAn6qrEsWCQZg506dK4Wd23oIVu+BOPCSjLX0ZOlKWSgSO3W6visaNVQ2EYFupcC
         jsW7CnUSm/+3puC1vX8hOf94LpceYVY5fzW7jeWdqocUCQGDW21+kksASCdUF4nFcpV4
         uoIsWXxQUBpGvsVPvtnUdjBTBAdsnMNroeyGfaNjnshnB53lUFrCYFPCEuSfsSEyrBIS
         9iCg==
X-Forwarded-Encrypted: i=1; AL+hErFQOrSOyMOagzER1xv8mHsv8d09vbCO3ARt5e7G2gDj6t6Q6zVVRAuGog3oRVmjJ4aJcPpHNexNgQ==@kvack.org
X-Gm-Message-State: AB4q+uHi4qpwKI8xO89aO3OXJlZ+RybtBNzDzknznL93WqzFt2EJeJ8e
	NY92ALKVYOo9nK41tCJzSkjTs6fIquUIKaDsjnkf9BkWwjaVeEyImPUhPrc8scqtOmMTeHKRieq
	YsoZfd70ZOQ==
X-Gm-Gg: AZFdTZedgcVhzEczOYQXsNym2Jh0AJO2tTzyV02UaUlOeZ+SOAz7NSuwiC8LHHjvBu/
	a5UfRsgAtYjdADxekFeNqyeaMV4hqCIfybDcq3rQWIXoANRZsY3tx8NRplV7+JECqbEKYhyMGwn
	dKnlMU4SPLX5ccQ7cCHc1GfGpsutkEIEA4dDOtSFlJ2rmQZnpU8+gqfnndx+eHZDCUCvkrMdPDw
	JTjvGnEVMwukbk8COh6jjfHUvbx+EEAe84rCr6Xj2fKlGZWPyVo0zgw/YkazQ/+njthcQEQvATd
	i79GcZOg1Fme3+MS3djYhW6JoGDlqjAqHuYUyIaCcDccL637G2wv+7YxoHhqqZhz7d5gMggPggo
	g/+vgPR+SAA0KIFBuTlJFqzMREmXjXONcPyhF8Ez7irW2pQ9isioeGkF+flBNLv8kFpuJpGR2YF
	MQ4Knj9+D7O8xmPczAG1X7l5fKvOWgRXTlZS/5FAo5ThzDcDiU9MR22KOl70WycOHmTDmKa8Hfo
	6hYg/zcOIjuk0RjPOaFD0Ve3ZPW9MLag8HydnlbZTs18Bv8qZ+VAAf7IkStCd0mlpHZQOaX+yvU
	wOilJxrPyn7m50BNupSfX/pgnzqSYPw=
X-Received: by 2002:adf:ea41:0:b0:491:e477:6820 with SMTP id ffacd0b85a97d-4d1eb5ed0f4mr16519162f8f.20.1796650696617;
        Mon, 07 Dec 2026 05:38:16 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:16 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak reports
Date: Mon,  7 Dec 2026 13:38:00 +0000
Message-ID: <20261207133807.3175503-4-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 092D5180011
X-Rspam-User:
X-Stat-Signature: bwraw3mzchghipur3hod1gaf958duxe9
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796651136-237575
X-HE-Meta: U2FsdGVkX1+Fo+T4rqiJLDuf++MfFjgNTNYrfguoYXsEWNFPgjTgLqcdMhdPUZGgmbmAtFXeJoUtI+xBN208GQYkLpqsOLDhTAeK17v7aMCF4OIXA0nfkS1VcFjy96U/v1Jep77/G++mS0HQkjDlGw5NdPxN5T3a2Bbb6nVtpmCCrDABtutz4trQnfVX4gWME0N/RV7ljO/7wAvo4qERPj5Q8M+BSZ+a1XOQRIO0PjnBOBh6bFcfeBUD5QnDfSW4TTAsBdf1toj0u/t4Ifwj1s607x79rrTEhqJmne8T/ongUwndaQYxHb1IShzjoP0JLwSZFjYxmpc04BBpBdHDMxz0o3KGU8We8Bjsuc6KcexdZySUTSeYtOnjV6nwQmVjRNJKDiiVQCz3dLhCjeOABdMMtQdnxcq1R71lnolB7YqQc4v3aZ62xL4CnhOdlB6gI8fCFmhTYUcgKqr1qsrsfJGQf6/R95hrbCYxuBqTIxDMgDVLvcc5QrNjZHNlCoVTyAurxhQU/yTTYD7VZknl8bZnVPpyC6d6N8U1XWtj9VnaLxu4xXiv1oTw+vfWw9HBHAbV9+bLfh/B66V+Cx1YJGhmOflkrvNFVDgBc1BpKQStYLKuKulcwmlR1+bHmUltAYVa9gfmg2iZu3RGq1tltFxT7ddEg5dgb9p8ilXmyqn/sFUPtK+qoOEPOMfNoCE5Bcn3DgiHtKLDc3haoG5lhSZaA+H531CcKI3DP3na8DczccaqlRUi0wTW7zDcH6HeK8zaCrySvao/KXJ05DmeOAnsI5sJFC1sMaCFrMYmCbLK8Z954V/+rOKpztercNmyOp8zTmP2AY/LfxCd6Um/L8VOOan+QtunJ61clyaj+IDzIeLr4wn9Up9arcpaj8Gh/weJBwLGmi6rzFEBo1Fhf6q1pgb2JTMC7j6kXTRQb4X0bn/we8AJfvRAY7RHlUABM2gJQZ6aKaMghMhqBkw
 jsznQOXs
 wTm8IgDw2ljll6od2Hcte1DwF1ou+6gCFncTzJbPYKG3GlT44g1HJUo5S1Ng5RqqguxnupWe5cErM528r5xI603qe95l2HP6S81K/uYEbLKZiwEamg9PSuK+4dA85ZzsgKZSeJ2MhIHAbhJrxqutVb0MdfIZqlrhhhhktaxDY/ytltrOk4e0DJqttuoRfaqnwsd/uev6G0Fu3TxCxZaHpGyJYnv2zlFq/cTjfErAfNGnkRvUQvnPwGgNBYGB3X/TavN2f9NQQ27S42GLGIP4x6rUb0nuwZrhi1nihraWUw6oq+WxeTXY89jGWmWtxlcfHXgd4JYnBkofpNsn7m+QQawIvXFRjLbgyE8jBSVJ5bJ14V3Mar/qthFU1dR3V7gfZznyWgDt06L/V8qi5P6vZ9+bTeQ5gG5kjH/5Qry/I3x5Z08ZNER8HXIOvAUU9COL6aGWofqLITi41G/hGYz6PcJG3ZCyI2B7cHRfvr/s/Skm4fHIBv/IPL2io39ZU5CmoZy46aRBuc8zypa7wh8oVHnAdaaDWj4FqIo+Q/VewW+IiaYTSYZS58pAH/6i6S7PLrUQ+E36p1kYWLdw6lLligUl3stZmRFQGqUUUF/NT4PDWdPODbWzR9htNekXSWHOTu/QYc4WTv2izgLY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

kmemleak stores allocation backtraces as persistent stack depot handles.
With compressed frames, stack_depot_fetch() cannot return a pointer
to unsigned long stack-record entries, so leak reports would omit the
saved backtrace.

Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
formatting the report. MAX_TRACE matches the save-side limit, so every
valid kmemleak trace fits without truncation. Preserve frame order and the
existing report format.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..61ff4a10ce11 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -378,10 +378,10 @@ static void __print_unreferenced(struct seq_file *seq,
 				 bool hex_dump)
 {
 	int i;
-	unsigned long *entries;
+	unsigned long entries[MAX_TRACE];
 	unsigned int nr_entries;
 
-	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
+	nr_entries = stack_depot_fetch_into(object->trace_handle, entries, ARRAY_SIZE(entries));
 	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
 			   __object_type_str(object),
 			   object->pointer, object->size);
-- 
2.43.0


