Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBD47606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ek76zVTb
Received: by kanga.kvack.org (Postfix)
	id 02C846B05B2; Tue, 15 Dec 2026 04:39:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 005356B05B3; Tue, 15 Dec 2026 04:39:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E82DF6B05B4; Tue, 15 Dec 2026 04:39:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C868A6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:39:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3F242120181
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:39:25 +0000 (UTC)
X-FDA: 85545719490.07.BA0BAA4
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	by imf21.hostedemail.com (Postfix) with ESMTP id EB2161C0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:39:22 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ek76zVTb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.46 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797327563;
	b=UaQPJbHGIjGAmPahtyIxBW5HRIFDKtHZQNGcH6U/Wx+F1zKo/1dSWMz0xmyPk80S6v8aP9
	0tXO5d0LgZzQ3MKRIxJszTISlPnsFxOCc4bgoJxCGN5oIxDv5vJDgnlzFt6bsnou6D0nXp
	2LI1qLYaZ7grCuxXJv8GE5bTIlDJX9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797327563;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
	b=62ezKs8aWHGEaAHbegYDq/1PWJyNVdQv4ykgRckfZwXiS1zKkdloVOT6aUI/QyDIi4Eyn5
	gJUyKkZvYB/t7ESyPqG0NzACQfWlKrOwvpLU0U+IC9HbjxQLHQQiBwzuN1jjW1AHTw/m0q
	JTSt3PeWZ4degoGVMcLmu8eDkCMZ7ro=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ek76zVTb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.46 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327561; v=1; x=1797932361;
 b=ek76zVTbDaZ6y3OfP21F28vUL0u2xa8CNDe3MC8yDkcprFZ+z5gKhPNn0PpzXrMzbPMuO7y1
 qLnDVMv/M4WEY93R4PHy342+vQoNEvMuxlprRPKR7G4TcXt9h7U2LC4nbh5qotwQDI2yW6UlAGE
 QNJfl+iUdDuQKYuzR6hRIkxI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4d83efbd49a6c58b;
	Tue, 15 Dec 2026 09:39:21 +0000
X-Mizu-Trace-ID: 4d83efbd49a6c58b
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/4] mm/shrinker: move struct shrinker_info_unit into
 mm/shrinker.c
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 17:39:07 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D69E6102-34C7-4953-BBE5-2374A67C7720@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: f5oibetoddjte37e1zi7zbcdy7xuxhrp
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EB2161C0012
X-HE-Tag: 1797327562-599383
X-HE-Meta: U2FsdGVkX1+w1byka3MONGrFrfKL/w8QqZb1+cBw8MNEQ1zk+kgCnc2LXAvmcoGQVojoLePCciPQihTRse1H87vavyx9xH5kIQZwYSCHZh4+zPfh4rq+XEegjZoV/Gmq+kPb993nCXdXnazUL9qF5Vuh1zadlMCt9zQ+5tZA6Ox+AM6GVpALxi1KgPavaLv0jktRgajTw++xidNW55mw/vC8SmBD/NMg5tR8GcpsmcRYjOQII96uX0RGEP8kMm7xvCA4ewEzQaZ+grgoHQ/8aRepKcmzDEpRW6lAQ1+2R3p8x8ZIZBjO9SY/MVGZBPtJ5imfGL+PI72cZL9GQi91NAdP3m/qoOvGCS/DRba4izEL5QhuDx5Ba4MRxQfOD17n5Lg7ck6lFPg2wvGMCzMGpAdXNzGtOEJptxa9DSFHETMLnLRzLClxSkXZLlvordr2NcZVFAtTAwxG0TYMYtbliDPBN84nASbKM8ZDBf5Os0XGhXfqngR84UQYh7WGjOc74I0ic2TYQxBFn3Ut9mlTF6pMl9+c2NrkKpZfjdVo/qeeMLHtdbCwJdmuKoJmZCzHeeNolLskFGLhD6fqsRK0Cyu6RIyFHwt43/9CscF3OABpFKmwO2uhifP1HADm91+KySvTf2czCKaBK0Bo3nKKmRNSIaS1Ihex8WLytP+jsfV4xwo4nNzw8PX19epXtDqEXEU0+CK1jdDymQStZQOQ9w4w3we1qO/HCdx3ws3sWCh8oddsvk4/hD9qFfvBogm6u92K4rVuMmvwXZS4mafVKfB6PrAUeZ9XcEAl8O2dHQd5lK3CcZw1jP5kPyubWHJGy5JTrDXa2BFw+U6AVygmloRAioHB+wb6MdzIjj5V17xKIrcqKlLu+mEZIbGzsfDY5nl2FkiEed+MQEkXWNBI8371vdcnjLHSZSpbI11mZvz1MHn5QCBu/erb2bFwDADXpEYUGahhEbCFX0Mtl32
 ejmbULva
 tgBZtFRshLm5Cqz8JNOhsuVkkpss2G0zzC8I0ocEeTazOxlDHkHQGHWxqX2XplOYW4AnofdWLkXzPyCGbfHAEPNItXuqcG6Bq/gLKmS+RUEJScOGLPm99X94LRX3w6ZY5Nr/N6aud3I4yWRSWlIvJmr9FJv4dHPaktFTkOQ83hiP1IhioePI02PoboJaSctGGd8dnqGhQhg9K5bxQ4xrwlhEokwaDPO3PNiCADAKY6wIrtjDqFg1kuK3y1g/vuN2LxUKVwMoP+iW+uuYjUicG5ekJDb7bqwIPfKA1KHWjpx/y/CYB4FHRJTP4Sf5EhAoVadKr9GGkl5TFcFMJl69aieQUge8gJueTlabe5Y1TcFDSgkROweXildSuiH0kNgQ4ZU4klXhejvuAyED9qrMnLG3mNHn9x6eeU4m5swg+KzcAVTfxidfbG10xew71wB1L2JzFE6n+0mQAQAJq15LOnIahQsoyEWu/4k10ebADGBAffMxh5V0oDtbFNcDDzyJuQ7nRa3kti+HcM/zborIm3KKHUJhiR0XW63vFfhBB4+bJK8npQ8RnZXfpgHvqZrfkd9v0OzwKOxpJRxtXGxjI6TQeoA5f+fZQRrlH+p6/PCW6xk8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> struct shrinker_info_unit and SHRINKER_UNIT_BITS are used only in
> mm/shrinker.c, but include/linux/shrinker.h defines them for every =
user
> of the shrinker API. Keep them next to their only user.
>=20
> No functional change.
>=20
> Suggested-by: Muchun Song <muchun.song@linux.dev>
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


