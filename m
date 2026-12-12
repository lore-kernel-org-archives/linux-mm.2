Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C13CA606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni7b8GFy
Received: by kanga.kvack.org (Postfix)
	id DF2256B05B4; Sat, 12 Dec 2026 12:04:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC3BD6B05B5; Sat, 12 Dec 2026 12:04:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFFBA6B05B6; Sat, 12 Dec 2026 12:04:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A6CF16B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:04:50 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6245040D5C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:04:49 +0000 (UTC)
X-FDA: 85535955498.09.05264B8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id A53A4160018
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:04:47 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ni7b8GFy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797095087;
	b=m+sXE+lTq/wYErKQuBc9cJpwdZ4hQg3aiVkuJiWn72s082iuHfMSWNvfSXhXX2Si1Si0VX
	afPeHrbiwgFbDkAmrgtLLKP5QXIpJ1EkMZqjRswXTNX565qceOX3vXuaA/lb3PCwi2qNF4
	7ZGueTgNdykSLpf4RstEZLr3/2sgmAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797095087;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+n7X2VlcZcp0RJuA6b+WAt2EgJVc6hPsTBtCY04BJwo=;
	b=TPxZ1rkiaH6qZ+YP8zzeV1oxjk+wsSRkAylpja66IxKaKqEmbattTbjcFKiOwOlM1G3kp0
	mPR0Bj41jvv8cDU2gY/cTVYL7unc2hXSAh+1Z5aVkLmjXpjamVaPQNccSiKX/NMTbgLKII
	GtwED6uT134LgcOeETX1C5sp6KT7VsI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ni7b8GFy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D71DC42AE4;
	Sat, 12 Dec 2026 17:04:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841591F00936;
	Sat, 12 Dec 2026 17:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095086;
	bh=+n7X2VlcZcp0RJuA6b+WAt2EgJVc6hPsTBtCY04BJwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ni7b8GFy6dkNhtjRDgoMS42qEr27Q7tb03pnqEEXZcxKEeDztz39RlH2GaBGCkE4U
	 2kkTdJSQ+LWjDNAQrBvhvtOmgTFoYc8hFdg2RajXz2fU852wNo6OBI7soW4pO9a5Me
	 pxnt6l1cCwrYNgQ+nlsgbQ1TGs64At55X6Damgme3m5G23EPP5ub4/6vvGG9k2CCpV
	 V+9lwxWSvWZ5lI6FXIJIF/JQ/GA6OUEjv6JV5F8vss0QHNmquDeMyVzD209l+Uap+9
	 VoO4ZnyOuOzi+ypaxADCmwBU5A8Vwmgz7OjztHNHhyQlpmVP9nUqDBd3Qp9zz6z6KC
	 QQJH5y1ZLYz7w==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Enze Li" <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 09:04:38 -0800
Message-ID: <20261212170439.159509-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-265232@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A53A4160018
X-Stat-Signature: eanqkee8x96xhtszhnf9ygcu84ain9u7
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797095087-182738
X-HE-Meta: U2FsdGVkX1+lQ257yes7RnRc8vEc49kFu1Lx6EEWXtZsI/WtHjOFfrrRJiMizjRCu/0BK61WubojrnThqmJ0HVDe7PzCu636+0IX3zSYFL2k/45aCdczE8TJotStzLt7UOZ1/6oDr7GL56E1axL2XFEBOxC3uCw87AA7TJXZzSsmSeHarqy0o4IWmTIB+A+FDGLWYv+BF/3rDLyBJM/3B+Tvm84LAHotSaJkcVVxXEECSC9OHuZj4r3uBGA4974RZ/IIYuOrCBvEHII8ryecws5p31Yx0z71WBgi4MRqiObVZpCKdno56oWDdGSIgZu0WUOK0wFse3VcjYu4fidY5jvhfyq6SyWT6vrPPbfHie78DNkj9+CRVyV7cwr8bvArmuddKQ283QMXpJAY8o1rNpE9VRzfJ9tIjmWYGMG0F/PMEyKxGlKO5jcZ0GsZjp1aO/L1NAzd1KPyCZnqZgws+5M7LPRvQNaZJKGud0e4ZPuL3Zk0YnJt5F/oiBfsTkzp9F4N//X2EQftVvkc/tVTXl2EFOAw/0pXbAOF/05m5n+BKNqNWmW44NMdfLfiJP3FinwnCDiYzGWkvAMvWkdMnJVk9KOnay2vvWJZsYy3KRD7mivgnU/hs3Z7P+2cIOT0P7VEciEEQoxuGSKQCOcDAnd49WbtphMpHSGz19U6BHiRuyTw0L4cPPKdV6z2qg1A5TxZPSYmEFEpHM2qIsgCILpgZvm4+NHkgUAw641aL9SZpQYa97l+ouITNLoUdNOCo/I9852uwHEF1AB46p3CqjQ3y9oGo6GVjfJMrCLdev2aPOGuJpv7DBG3r3tIE6NlvNiYIH3JHNEXeDXJotQquGmcTCGY9RAftuaPNaqAlnv7k30REIlCBaUCJHVaBbn4ztjp/aZi8HSYLSUIqgNyH1zMRcJ3Ti/J14uXcetg6iKjV0mhXkHCnEZORq7w4b1bU0jpfP2QuFdNPw8+0iY
 y4G+boze
 2TODBZ4MDIl/44d7DmrmhDY8N67nm/9JyUOEEeWk9hJeg/6a+Jvl8LUgWYgrFkmPcyUQJoA8dVKAI42fSto4L6weMNqra58BXxUXb/zEgTgd9UUhpV3ED6/MmgYozkdd/TvZxTrOsKWGM9s1cTe+aKYwOKlGDiTZnL8uhG2UcQjOogY2DIbIhj1qzv/p5q6FDfBGWy8ttDW5jkBmDI4beM1sSYJpCrs+5A57+5WkRHUhu8pcirkhQ+IWMDY3OJKvMH3hbXV2HM57LtCVx6jHg0vxQl3brI4jPQ/ce4Z0w42mUMgjTuBv4NK41DVnORmdQ7pqtO261WtcQAaAGdRAnAUQnEsa27Ib0w1ypHINhhSJNntgSrLC578jXutUPjytCrprW36xmfret1u8Ryy7b2Ruy0PPpQWED0OjomseSL3vi3Dz6jGFXXRh0Wn3yYdQyvbCEXUqBKDYFFVtRmMqWniBP1JMRAXyZqiPadM/nLeE2TYPF/qUxHcyfdI6NwzF0o1R6gvaDoJPD0/m8F4AyV1/F/4aeshcvOsW0AcX5HKiqCfY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 08:40:13 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/damon: missing Fixes trailers for 32-bit age maximum
>   fix
> - [Low] selftests/damon: age max uses native_bit_width instead of 2**32
>   - 1
> --
> 
> commit b5a338ff2c17acd4d85b71b4c1f1bc250760ffff
> Author: Enze Li <lienze@kylinos.cn>
> 
> > selftests/damon: support 32-bit systems for access pattern age
> >
> > sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> > and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> > the same -ERANGE from kstrtoul() on 32-bit systems.
> >
> > Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> > size maximum.
> >
> > Signed-off-by: Enze Li <lienze@kylinos.cn>
> 
> [Severity: Low]
> This fixes a 32-bit test failure in three existing selftests.  Should
> this include Fixes trailers for the introducing commits?
> 
>   Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
>   Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
>   Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")

Looks a good suggestion to me.  Enze, could we do this?

> 
> > diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> > index 0ad110be0fb94..b8f0c065abb2e 100755
> > --- a/tools/testing/selftests/damon/damos_apply_interval.py
> > +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> > @@ -23,14 +23,16 @@ def main():
> >                      _damon_sysfs.Damos(
> >                          access_pattern=_damon_sysfs.DamosAccessPattern(
> >                              # >= 25% access rate, >= 200ms age
> > -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> > +                            nr_accesses=[5, 20],
> > +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
> >                          # aggregation interval (100 ms) is used
> >                          apply_interval_us=0),
> >                      # use 10ms apply interval
> >                      _damon_sysfs.Damos(
> >                          access_pattern=_damon_sysfs.DamosAccessPattern(
> >                              # >= 25% access rate, >= 200ms age
> > -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> > +                            nr_accesses=[5, 20],
> > +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
> >                          # explicitly set 10 ms apply interval
> >                          apply_interval_us=10 * 1000)
> >                      ] # schemes
> 
> [Severity: Low]
> Should these age maximums use 2**32 - 1 instead of
> 2**_damon_sysfs.native_bit_width - 1 (here and in damos_quota.py and
> sysfs_update_schemes_tried_regions_wss_estimation.py)?
> 
> Unlike max_sz_region (unsigned long), struct damos_access_pattern defines
> max_age_region as unsigned int, and _damon_sysfs.DamosAccessPattern
> already defaults age to [0, 2**32 - 1] since commit 80d4e381075f
> ("selftests/damon/_damon_sysfs: use 2**32 - 1 as max nr_accesses and
> age").
> 
> Writing 2**64 - 1 on 64-bit systems currently works only because sysfs
> parses age with kstrtoul() and damon_sysfs_mk_scheme() silently narrows it
> to unsigned int, so using 2**32 - 1 avoids relying on that truncation.

The sysfs file does allow 'unsigned long', and cast it to 'unsigned int' when
assign the user input to the damos_access_pattern->max_age_region.  Hence it
automatically becoems UINT_MAX.  I think it is fine to just use ULONG_MAX here.
Using UINT_MAX is also fine, though.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212083126.596414-1-lienze@kylinos.cn?part=2
> 


Thanks,
SJ

