Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E303A606A337
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgIZRAqx
Received: by kanga.kvack.org (Postfix)
	id B46976B05B5; Mon, 21 Dec 2026 04:31:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF8606B05B6; Mon, 21 Dec 2026 04:31:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E7496B05B7; Mon, 21 Dec 2026 04:31:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7CEF56B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:31:07 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0AD12A13CA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:31:07 +0000 (UTC)
X-FDA: 85567471374.12.39821B9
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2B2BC100014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:31:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AgIZRAqx;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797845465;
	b=zCg1FyB1l0t83wdK+gBGanojKs1zvuDe9mhOdM2wzUwoD2CVVkkbEU9qLxGpNIUTGjQuhV
	q1I2GFmgnXZhtVLB/vuOGeIlCJ5NRfKzKlMpAVf6lVNry+IdFi1ZM8CgpvoB7o3An5AeUZ
	6XeWGZ4fi9XuIBUR7G4F/lastVyVmqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797845465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
	b=YtkwJHsCNEUrmBuuEF2a3g/I7qdQ06aqeg15LMHe4PPhcjNfe3enwi2Dl47kIaEyBVZcPj
	qbnpoWBsijmm4s80qDbIH2EJ5+87i4dZoDngizv+/ib4m098j3L8hmqJ+JJiVVxH5z1HC8
	NnXK5/arm4lg0sjA1l5dZRF02rnmub4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AgIZRAqx;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so2118195a12.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845464; x=1798450264; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=AgIZRAqxdngwmjEDtntZIU56GJoMnKxp1BAhrVLDvUCknw9JUR0Oc44yxO7UmxMFul
         xz6RJVJmiDm9BWvLHSzpTVp3fY3AQfGGB2/EBrx5FZU/j5DsyBoztXOe0yOmgaQ59mGo
         yTy6hjQBKxpLw4Eawm8k9RdyrQdRLvZzYjIRnQwPhKERzI5pIyVvYZRIn3YUUZm1GsNx
         mW39NkuLJpZXi91cNKA1vHf2vbb0XK2wLh6u/ZNItGqV8u8TNds7+YahQsdbnCITfzxc
         ukIUGyj3K2CNd6ClZLQagSD/NPFEAuCFSrBplLaIS45UIcOTL4frG5sGTX78dSVkPOFI
         I7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845464; x=1798450264;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=eJ+5yoTcudgkoINA78ZiSPyavJOSk4+khClB7lC6kYhJyrnjlUBh/41svRT8ajk79B
         baZc5Zz1x4MeH5lDstHhi9dOVCj/noiHrPvGCxWBkM1PR3fJGJK7OiXdVwlgjlP7OKxW
         3BbikxipEYroHF1sELDJaT1RYKssdj2grtOdyh0lxp2T3ytY13M5ce+r+dt40swAhi6a
         8QsgOME4p2FWDh29akiHLPxG1ygcnw4IYCCuIiMdYKkazlAI8xfok2AoYG4dmr7LqMai
         kSKiBW4NJ1BxjLfDyIGo5e4FzWmyi4K1oRmGX6Pwb0v1gymwEdKt1z+/vpmviGuHzeGC
         y0IA==
X-Forwarded-Encrypted: i=1; AL+hErGvXizUIq1G9I5QUEpAVVPKQ4p/GSiNJWl0KfqO3TKFZD5wg0AbgDMDMguVQzVEGneovc7xVxZoEw==@kvack.org
X-Gm-Message-State: AB4q+uFwZ6nlncs+mTCwqJSNRDq5UrL1HqEk9Jw0GjHrJHkYP3DNaLJ4
	s0vtJtx12Zfw/rjPG9sToj1KLvFiaS5ZgbRqupIQwZSy/bT4yLLrtYDe
X-Gm-Gg: AZFdTZdVuRfIJ5wya5qCVmJhX361BPf8TWG8L8B7L/dZMEiuo2/zIkHpSYktzHzreBz
	js743C2NKJNQICZ4HUwL/tAdj+KFc6wsaUf2MMMJ5mHwtaZ6XL2s84493uH718H1NmCx7P0S+It
	nCU2vgvYG05GlxB83JDy+lCEV/hF/cNxNzHcDRsVhabFt4hKk72a+NWi2qtYTxfP1QyC+Vi1jsX
	nRaAx+2p2bEehTLuVvjO4XeiYH+7cLgzNEpD/1wL95TVvb1dhSNnW/ubwY16vwM0w2FVlPB5gFR
	CepZcjx1+uGkU1QbPUoFDlYhTSYsnMbZYFygAxrRyG9ouotrIR4BFCg+0FXzJF8XjRstOmrLPW8
	daW1eyLiEgZg0oJUMNAAPf/Zha7faSdSrY14x4Md3V/FnDVa8/Df4soPVRLvIwil6RXJuuaJ5/3
	RyGKLq2wgk2vs3k0AVY0QL0b6GJvDQNW8dMrg6kK1jFw2RaKng1nHOONPaoRDELyOcNWiCiUM+W
	iPVOJPbQmaTJ0rS426RytcMLJStFPtRXlP/dILcMBjIuZoJplnRn2X7ivhN2R1SRNynTyVv9FX9
	o67MDRtszM9lvrVNWQte0KawYPktRkrXuGYDFF2cSZV5qK1W84UWHMmvEDppjAOvUZzqcoKCqSj
	bwEMm8XyTefvp2gcOk3pKh4Dz7KbUXAZv5Eb7kzwUWd+oWez4S9NFJmvWU0B89vXf2o/Ir8uh4I
	5yrTLiHY8=
X-Received: by 2002:a05:6a00:94c3:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f24613da71mr5261826b3a.50.1797845463688;
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm5115642b3a.21.2026.12.21.01.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 20:29:37 +1100
Message-Id: <179784537748.700216.6077791876406439182.b4-reply@b4>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
 <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: c3ukfqtejiu6ffu3mrdjtdg69xtcinod
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 2B2BC100014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797845465-162186
X-HE-Meta: U2FsdGVkX1+bmQc57180kaABTciLMQZoGURH8EujF45/Tk71yRtKnp1nRgQ/i9Vo0nyaS92Rhmiw3I66osX3aw4C0iRY8IIgbQ4YAXgX3DWLyozc7kkQvK0yd4yWFIBwi8cD/PcaGPpAmXQi3CpIZAVsUCdYHbsW04vO9SiFB+gDXlaCFxJVAU4b2rJsDQ5v3WOVrpD0OiXy039ZfYDbNj275KTkMX3uI3MW5123MSoSQOP8Pc7J3x4OZTKwSFYmUsD5UJ/4HJuwm0cz0T7IfNZJxq//kwu/eSswGZeiPtBwwExlMaVFSWUcNbwdPUlMjl2LCiBWa4EgPx8TjRBCCuMwf4/lx0v3nDAVqdp325taSH024ZfBPw6xul5l52EWHzloG3h+IhfG42dQRoODpkjrZ7dH4Db8ygaT4bppBix0D8MxIN58jQcRo0F/IUdDMgzg4vMJKQyvqUaHJ8tAFXYt7JarV5nZtuA2CT1gstu3ft9mW32ozify2cGFLuL8eYFE3d6AlnpB1JJ64S2nTysOWM0JKELnUxBRN69YKD2nc932jqsIh83q+ha8ixYQkTm87hpUXSjRpEA5l166B3qIonZIzI6rTpco46L2TZXIriiz4Z8j9G08T5KpPClxlfqLlApz+gEwvwKIIPmyhA3kGa0mhQiGBiK3zVhrVOmZYrZN3WzPrHxAam8UtrkqOxI3ID2klo8cBQ9rjegSp/8I2Vbhjmxgy6/x8r2gczugin2RmzJjpJIldodenzybLNSP3gUh6F31X42xH4SjvXFhc5ZjhLEkJa49RExsig7QocESSpvDzSnFC3qjxGURH7CFdi1kzlLwdW3YFf01txsUukMmzBk3V3Fa1ma3zlFOf4yunBcLk4zUjFzLqQiD1t+0rKj1czuLKuH/urjeGBrRNmhvCXxqSgFbG4PBxRD8dhOwyh7IcFz/N+ooZjHPam8IxnzFcIjQrJPH6pO
 3I1vrcon
 wd1VHr5OeGG+Gaut7g41rWbQS9kcgrei2qYil19ZsW6YA+BKGVk1DHkVis53YBDlSHjx0hRilSTt9FVxNcvECj3vLlFS7Qn2NiR3/Y6HI/OxXR8jTR4AS55A6UqpdJFDv2xFEo1XYSHXxnGRplvoooPVObn07LuuzDyCF8sk+wjQKn0KIAHOjZJPITqx+Ijr/2qRelr7OhlbMJyG8/em+1+yqI/2c8ESM/LZJ3v3pApYEvbzTYCd43OREPGGB6lfqC0rpiBhVO82fP1o9Chp4uUwVTscaIzgeTH0apxXlNvCZ3twpsExQgAGWJqD9SoYbDOt2qs2tNZcC6rGL2ex83XqYOlRULWUO3S5DKLTQUbOJ0gyPYFmN0LZZVZJhj1l7SkYMpFiJQOXYEJ9zO89a5ahOYuioxHaYGRwOjVSBqpj7YYn/UwNPyFyn28mfWMz3Xs5x9BnyiPhcLOJjzEVY4x5wqg1DsTjGqD1qfLhieZjcV/GH3ftUH0JplylkVEpfvDvY9gFBH8GBMDBa63p8bISagDiuI8s6/hpCMwpU1m1rzYakPTfIq+fi58tPdoS53CRTHPLLgLyf1XS6m9WxVQOvAOzOAgd3eXIfAl/cMvkMlBiRM8n7J+mORWHxd1y/igJC0Od9ab3QcvQepSi1xpWsf4X0Uu/+Tih3byCjexwJ7ggVWzU4ABTZyjU844iTSerVXIP04HkjnEGtwvsVTJ5EsdWXDvxZLSUFjCRC6CnCPrRyGiaMA2tVrFuvPbo0AW+/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On Mon, 21 Dec 2026 17:00:44 +0800 Barry Song wrote:

> I'm not sure we need all three Fixes tags, given that they were all
> part of the original MGLRU series. Would the first one alone be
> sufficient?

Ridong suggested those on v2. They all landed in v6.1-rc1 anyway, so
fine with me here.

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks!

Thanks,
Aveline Noir

