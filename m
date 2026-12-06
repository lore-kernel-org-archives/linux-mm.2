Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA62D606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWnDq5YL
Received: by kanga.kvack.org (Postfix)
	id CB9176B05B2; Sun,  6 Dec 2026 01:20:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C90776B05B3; Sun,  6 Dec 2026 01:20:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA6396B05B4; Sun,  6 Dec 2026 01:20:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 904F06B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:20:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8D7181406CA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:19:58 +0000 (UTC)
X-FDA: 85512557676.14.A17D443
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id ADB70C0002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:19:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XWnDq5YL;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796537996;
	b=xh1KVvvftj8df/aID0GIVtk5Go6Htqgpeh79FJSL+3LSOBQeOv6IrcmMR2BLDSaGO2h/IV
	2Ldkj8/rHM6DUvDpXmnE/8ROkOiDJHtgVXcs+2ZjGjiPODwhjvwElAVouZcKWf1O/mHnRi
	Lazj1dGhI4zkPjipw2Xwhf8ik+UfKGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796537996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wlhLfGBuVYghxX5+1GoXZIT08/6k3fGvBwiEW3JWbQM=;
	b=7iRSpNvqtFVHb35anRQxLnMbYPbGOsVppMYDM6IHToTv3zXmTk0exMes9UNcXhA9yDasZ7
	IchbgT4jnEjvI4xlCrEPKUSoLzr2i1CbGwD8KL5xWHkoOFxep9DCLcTVXJpAW2LQqgdAPI
	cgkzIOsGrArQxWLXJkIHhRD6JtFIV+M=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XWnDq5YL;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 82E5F60A60
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:19:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC181F00A12
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796537995;
	bh=wlhLfGBuVYghxX5+1GoXZIT08/6k3fGvBwiEW3JWbQM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XWnDq5YLkX/i5VX70n0L8XyyeV5a75c3gOAhMhlDd6JP0FhrzPpcQvzhmkueuBpyV
	 +gqlX57kWgE2YyfDgHV8kJL+6Qo+dcnU+klC6jlM2znsU9UicHsaNB2egAhIujs7+c
	 4cijCHqmdsHvpsnH83IJfjDDHxZHp8FaQi6SXLZzRVl1+3+i7x6PjFt9gH5/pvoVFE
	 +oKmoM0NMFGYMeFHSDGCLy1dqFF4lgEkYlW7ceZ2VDifSRgV+rmPfAsljamwWFZGb1
	 N3su5rb3YGNKgKvEEhnWhKJw/giq6+xlSckOy3qJaYG1TSIaLBglu5mupOnbXGhp2y
	 GyGHrtQI+DmrA==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94a440c3a02so209764385a.2
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:19:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOHbdhJw7hpx4jYPFIlgyUiQ64PHK4NTRzM+3EyMCwxg2pBtST2AcQ5c9jph8jjwPPmYzqEPTC5g==@kvack.org
X-Gm-Message-State: APuU4Z8tv66uxKcjRgLA1YgEO/5gT+THYN3DC5GE7O1TvQGKBL/PZGu4
	HySihrf8H/MSNvxbEWZzmswb9utLHm3Nd0pyJlTfLNaLYbBH/WqPg2DX07SgO/wnpy8FVeBmI2b
	lIcXzq66ehl+E1I/7PI7g5mHOF0kkPcc=
X-Received: by 2002:a05:620a:4809:b0:93e:95ce:539c with SMTP id
 af79cd13be357-94a8268dc3emr1023846985a.2.1796537994587; Sat, 05 Dec 2026
 22:19:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com> <axTzkF6jZLzhC9aP@google.com>
In-Reply-To: <axTzkF6jZLzhC9aP@google.com>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 14:19:43 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
X-Gm-Features: Aa3M54oLuBpD9_Y784cGaPzV3ODBy3VIOOEbfkXZZqIzxx0KR_Z4OmhEIXdP6oE
Message-ID: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ADB70C0002
X-Rspam-User:
X-Stat-Signature: bg1j3tbqj48zbxcnnkpy94t148edp31k
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796537996-310365
X-HE-Meta: U2FsdGVkX1/LAWiUTESQRQ7UHQkrur4292iB7eiq8lnX5toVq9WVB68f8EvKBFdn2E2jK15fIrkdwgZhXtOWaUgNrFGAXyyp53ldWcJESSERbw651SBmd2qY5o1DhkOGoBNqjOFk2UnEdQ5t2UzG7Jy+HeDHQ3BAJ3EImARrkcP8pMSo1t1JpfnKgiYcaByeMiVsNfgoLe6Z7NWmT+2Qn1ALeHX7yad2sLtFrvtpfC7c/PVZ5vhgfvvwccXUm3XNv7kgXJFMO9eCxqK2cMacJgYy076UkeQrTcLyNpblPqfvADtjWQTti/NsN3OeLWsEKSinBXSO2GZfyWFOkRtJAGoxgnOhgGQi5KnecHvGPr3varacjLnrCqlUY9Vw7IaAFUJQe2W+FFSWfIDsuPAWM7330UsmvJf3nVoRbNMZhdkiQBjlCuBI3DPJW/Bnuo4xbKPElg3Qx0eBoNvYvb7HhQshwMHnTnQx088iAkRW1TcVNnrvr+qQtBXltQBuikH9X6x8YnDdWQRf8nVYFLTxRfEq4EK22bS1HO4GkFYzOtY7zZNhw9m6TMUWMG3BOVqRvsANFr9XAWrg+PfOCan+qFGKRerRUe5jlB3FSZUTN6PTcCqUp05mHNozNRxsGw2yuOvTT+RzOWadkgnVXtQ7lFMQqNsMmNmEDEWr8EuznhkoGaWgacfDyXfm55+7BII5oOAqp+ejOmtnrswTAbc2TlAAAlmv90bPltWeuyakyrz1SrIT7WvfQz7DUnkYmru03DHq8lMz8WbvaLSzUU+ZWtmxVIWXMacpo4fvvQdCBfdts7BU54jyAok95y5taKPnBgOQDpkni7zoikOsOgcC1H8RnPuLUkWIvQ52v0zpihaJhRr3NVy18etVn4TUr+4R2JPbzfkMm1qT9CSNQjrJHRMZOfw4lR0FkyHPFR23Yq1Z7RULOcfF+YL5ZZWN42Q6RkUnd5/IHEphoJ3NPiK
 qax+A/Yn
 uOcGXcv7TFH71bmnJHyEHqBUen7oGHxli44aK4cl+LevdpUyNRnejWkOEZ9oq4dDNVC5cOZt/rf42ige+nq6b2QSoJFA3uAY/HAKrdOVpYV7F4ksjTIY4MRtsbiR1w+LwzmLJryxs1o1SEcFrxncRiMR7Bk4keW7GNTFuy2XEYoCahbG1zKkduVzXzZLbF6eGitAlDwnTmLZ2zdlgpGgmZ/kvANcLQl1M4n0idIjDxNPkknQs7bW7zP2ZNNYAv0ACjDLQA/cVi7oV/IKHnVlkkEdrTH1EagHT1pdx4wdtUml7G/4aPBm2mqlkYNMXrdfgO/6yEGbzkg1ABcQKiLV4M2krWoTudN0torxgICJtXwG7FQkKzeQ/157KF+3YJC/U2wdGFbwnsKYNrFxQjYyEPtkDTS5//3T3HEO0jgUY17LOIeTGTuRBaRas0F59hmOmHcKO+OPoDY3j6ZJeKA6I+yFOCdczVtW8NZp/xPkbkVzPGIdgrMT+mKzrsYIdL89FIKd+HHQPzx3EBpyKI4pKjrViysBpnUMWWuZgD61SFgUneJ4+4rvjiI63wkJoufKjOtsKl6D5C2hYAHw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 1:34=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> Hi,
>
> On (26/12/06 13:29), Hongfeng Chen wrote:
> > On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> > > On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> > > <senozhatsky@chromium.org> wrote:
> > > >
> > > > How about __local64_add() / __local64_sub()?
> > >
> > > Makes sense to me, thanks!
> > >
> > > > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
> > >
> > > I don't think so if there are cross-CPU reads. get_cpu_ptr()
> > > only disables preemption on the local CPU and doesn't prevent
> > > other CPUs from concurrently reading the counter. A remote
> > > CPU could still observe a torn 64-bit value on a 32-bit
> > > architecture.
> >
> > Agreed.  How about the below?  It reads the counters under
> > u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
> > 64-bit u64_stats_sync is empty.
> >
> > ---
> > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_dr=
v.c
> > index cadce71c2d2a..820e693f0593 100644
> > --- a/drivers/block/zram/zram_drv.c
> > +++ b/drivers/block/zram/zram_drv.c
> > @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_add(amount, &stats->stat[item]);
> > +     u64_stats_update_begin(&stats->syncp);
> > +     __local64_add(amount, &stats->stat[item]);
> > +     u64_stats_update_end(&stats->syncp);
>
> I did a combo of syncp and s64 [1]

Nice, thanks!
That's exactly the approach Hongfeng proposed in his original RFC:

https://lore.kernel.org/all/20261017031542.3504947-1-hongfengchen@xiaomi.co=
m/

>
> [1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozha=
tsky@chromium.org

