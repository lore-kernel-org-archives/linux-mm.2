Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78871606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7s6nxeb
Received: by kanga.kvack.org (Postfix)
	id 6F9A56B05D9; Fri, 18 Dec 2026 06:12:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D0526B05DA; Fri, 18 Dec 2026 06:12:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E6226B05DB; Fri, 18 Dec 2026 06:12:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 387F06B05D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:12:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD586A06E2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:12:02 +0000 (UTC)
X-FDA: 85556839284.18.1BC8FB8
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	by imf01.hostedemail.com (Postfix) with ESMTP id DFAEC4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:12:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o7s6nxeb;
	spf=pass (imf01.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797592321;
	b=queDKPwELK21iyXQYjYQ8njXPfMrxTjN6L5RZMTsl3mMeKOgQ2b4YyhBI6XetE8a0MJRMR
	eoUqERp4j3wLVehJBhORse8gmvtKxDbEkVF8qmEkptmLNRXgxSm0BmkX5Gwo8CC9SqxJy0
	fn/giznvvvYJjFAWnAX2jkHVD1nshC0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797592321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
	b=ksebJOJmRqcNeI63EoD3/Ni9D/huQ9Ra66RagUyXlHNouLvlKv+/RWfGee8aFE0I+M0a8b
	lG7VgfsUPk08NJlUrAmy0yd0mglUify6VXi5aiWT32SHL5q4tujmJr8Ko4uTDTWRoB6Vck
	polv49VZVl4GgVRr0Xhd31PCYczPHEk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o7s6nxeb;
	spf=pass (imf01.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so5941965ad.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592320; x=1798197120; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
        b=o7s6nxebFeM0661U8ZHZ/YwQ1fjQ7YQKVrDLlS4E/A11BGCx8U3+/6D5p9oO99GaY2
         6fL2zSfJWDtbjSnn8lvgqlmMoa4vi7nOid2Sr3CTnqKsoSzkmgd6WxRguMG4o48LnlTD
         PYyrMKHzRuYhhryz+H0i5iQSNbA3K4f+BPFvEVvg0nLNrB3isblRf5VgD29RTf9BhqCR
         J5CwRSO4wQlgNPTcmX43XN2z0YjGfU9nSIZREom5Tx2p+vo4d7KsJ7iJVswXHMjI8DY7
         0E0iJaMScrSgSLffjNDm0N3EFTopw9sWaGuhaWOBv5WFoPr0jbwbzEMAttvoZ5Yt6J6s
         tTYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592320; x=1798197120;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
        b=moqnfph+mqjOqLS0d8WEHjdJALcoFkyzANLs7bOceWv2GTuCpCx+f81QbQpXNZh2L8
         Nulhi9+ck48aJMPVkwlkCqg4FKtf/sOzr2QfRvU4QNdTYoCAFmay7LP+kLng5YJK4l8X
         F5BDoeaExA4cYwih/lO23vZN/bMOb+6cwHcCrvgh5ZP9x8syRvChE3Lzo26bL9lxgXoB
         TT3oOTwoMHtqn3z14UkMQ0qz98nEt9bWWCbqfB0ixz6jFqY34PaPavX5aoutp/PcpY+R
         SjunTS/jSoJ+HWSrofDTZk8FR9jQ4Po4zQindlEbL+28txFY1Zy7J6698wtup51qUaBB
         +NKg==
X-Forwarded-Encrypted: i=1; AL+hErGg5tdL8EzHcMQQejzJyv/iNWnOlAB+zD2Ip0MVI7J0sG3rDdOry7xJ0oXtWUIxp1OQuyiDWLisNQ==@kvack.org
X-Gm-Message-State: AB4q+uFx7bQ/9OAHs+avM9lTiZ0vFR36Bgpq+noX03ieBZsuX7qWLdwj
	ucNGeP3M7i5wid5v6AtRThJ0BFLnIsIM0Bk9hr/6VdGWw7ceDet4B5CK
X-Gm-Gg: AZFdTZf1EYUA462iin7tvizytWToB7ahQidxGiL5XaPx9u8I/Ej/aTNF35zx0xLa+vu
	lh/UmgKZxeB0EcbEUA58I4hmp3Q/rsKIn1Pd+9y1+J/KoXf53cb28Qc6tK30RX+/NVaXtRjQelT
	3PZQVg+wopbWLM+Z+cW+PrL/L2H+1kw7eOvvnXBx4LXAiV3WUt8Q5Oosc20f/bmTP9enEZddu88
	45jFaj6dxb74hui0L9kuHZkrUZjinCNQ03yXoYnIxzimL7hSF3ifdaWYGcpEyp5HZCCPRM+qdhl
	faHu2nzDH83jDZU4612FmraUyEzMsFeDu3BqnDMh8Z9rPPYhwhHEDsNa01TUgtMJ78gFl/89sAq
	UPLHYe7tawvYonTdcHVBUbEXGDEQDJRLjzxwPhRCv6uShDDfKZrRp0i9xRy6jVpySqh1l8UcU9O
	6bdNYN9ElzW1A+4aYmy1DLnZucq2z6gORuF2KeSbZzaJfLOvCWhgrS0qH+betYaQyYreMTEDHIN
	G0qtYc6J9lP79Z63oLSsm138mZWOUHM2jC1Tzdq2wnGwnTH7DF2mdS3mMWDo+5zUl7M7pw21Q3i
	R3ZhD5ZxTy33ju3vSnvr0j0hvDSlCGdNEw6mgZEGsoYsYIddjE0ZqoJfcWI2/kQIBEh2cCOXqG3
	J5SvXw6gWX+juMl/KRWham+l8soLm8Cn27b+74/muriUqajPv2OITSyz6C4cCDLfzVppkH0oc/x
	uu5XCIFOZo2Bl0R1DG
X-Received: by 2002:a17:903:1a86:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f548fef55emr46317435ad.29.1797592319585;
        Fri, 18 Dec 2026 03:11:59 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm93782295ad.51.2026.12.18.03.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:11:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] mm/mglru: cap priority in
 lruvec_is_reclaimable()
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 18 Dec 2026 22:09:22 +1100
Message-Id: <179759216201.453210.8816161408135261612.b4-reply@b4>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Kairui Song <kasong@tencent.com>, wang lian <lianux.mm@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Sashiko <sashiko-bot@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>, Bo Zhang <zhangbo56@xiaomi.com>
In-Reply-To: <20261216084713.3037720-3-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-3-liuxiang.277@bytedance.com>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DFAEC4000E
X-Stat-Signature: ukeohqsm6d6pgweyunp9k7z4j4dn8n7z
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797592320-475277
X-HE-Meta: U2FsdGVkX18GkoPnzvqcSwqf8sg6PO/c9L1tWYisFUDC28NV6zdn59bHeP5nOqjMA/D9KbsMMtHlOUpiZEmIdGk4X6UHycPfO8n/2GB9Jrr2nLGE4VZC+RTdPkiu2d9xzDKxEwrQ+P1D0KGyll/p00bknwbAWegg/8IFq27DtCtNbJOmETXmi5qD0+/XtT+L/koFkUvgytFVLcYUScP2d4+IWcZyEAWTrlN5voi9tYQqUelNshsaHYfLqvh8SSdEDU+pnTaqENLULvKULgKac84InRDvGPFBWZ4VWQOoQLuv+ywwhp07OnVqIqVU5fa4oTfkZ9+5fSPQAamlqM9TjFoBneAcAHFxjfbqyaoyX8hxKV3hDnXIbGyK6zKye+QvzRmwsn9DLRuj2oCXRWEdoUhfY1CXAzF++0oTYw+JTAA6UjhDK/bqysnGS5K/sqogEGPltWRXM76SMN544A8RpDMLELvsRU2rMreteJwDZoOcF/YwIbeGFdKyLe2mbNwQjFJPlmGJKCAxsrz65WY7alwHzXwxjeQaJAS8wYf/KDfrZian8hbsq9tOP/8kScc6nmZ1Oer2AEx9R7I/UYzlUBP5N8enP5Ym4Mp8xxf9z3a/Ty212JvoZmKT0QhSy2Lmzaf501to270uqaQehbZTlv8vQlkeVBLMtbiUnq824g2YrVZ3pFtkiULWHL9ZkfbhZ/uepYYT6vk+q8i4zpV7c3U42eztl6p9LWVAKy/X6j99otiU4zIKpWs69F48xDz2TYqOwXau5VWWiskrQDJM9l/GAeseE+v9x4lZxE/CvvfOn21QzpTcXGgqy0a0MGvUPPM2K3YyPlIijSFETkV2Ec82Twok2T3M0JLr/ZfRyIJzkm/sSh/12tSj+I7uHZVvur2hYM+/yW3aZeM2D6UqoaHXO7DIz5N2oppDMPFPq/bRTv3I4Y6xbrUCJnd9+crA3AQnOry+HfKBTAuI23w
 7nXugjXY
 Dp9Buqmd05w2an3bgIW1UjTjCSlxwQNMJHtzUT7+cjmghtgq9ciH1xvgGb6Bf3jxr8mD0f4W8J25eC6oidzlEctDMN/GlfIP3nm+d3NmHieywVNfERjZYPW416rFT24t0FGbnd2o+WS+FkfaTCKRQo4/qkNeXzG59fsmFtWOgCbp5LuSLtYgccEst2Bco5UJN6DwzoLm5So5NsQLqUYwaDgk7czdgvi/177GNmpC6sL4KzrVyjABtrjell0Px67plkM4Pepce1IbloBUX935Mxcaf6bnNaJBX2DH8cZtwSCCSUyOr5Z8EUp8T3ELgefZto0Kp6QLW7q4pJRZsh2S8U6br8AZ0btSqkeBSYgppI3BihZyqt7bk9nTTSznRcTRpNbWOIa/wdbKO34h9l04mJNTv63pj2U19d1puI5xFZbnyM9xnB8Sc3juTP/ydCb3WHOAzWG9LG00L3uuPo2C1FIdElfogUKIPIcacxxLA7AwcSWX0olqwPD8/tT3ZrJsg8G8fpFrp90GyP90QGDBCNXRO6T+GvYQakFWrkZdcVNwe0sfYpYlwltHsJ1ndorS9MNXrPMjVL9vxf0aqcT3dyuo/RalKHhAvcVozqStNcyOdCLQUuo0cntq5RIZz+qhFWkEqEHkjnQ/LwfB/K5fnaiL+ssQThKS1sRtC7VSKsc4KY29Ce8n84VH/iHoMb38JnzHTNlhNGsGKzM1lM4jz/HFzhUtUJnCBd0O9Byj67H2SSlwWM4aUHn0LdlxFDur/fgiz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang,

On Wed, 16 Dec 2026 16:47:13 +0800 Xiang Liu wrote:

> Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")

v2 2/3 had Fixes: 30d77b7eef01 before it was squashed into this
patch. Should it be kept here too?

Otherwise LGTM.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

