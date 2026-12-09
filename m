Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 305FC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFA+4EDn
Received: by kanga.kvack.org (Postfix)
	id F10156B05B4; Tue,  8 Dec 2026 23:31:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE6BA6B05B7; Tue,  8 Dec 2026 23:31:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E24D06B05B8; Tue,  8 Dec 2026 23:31:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2DB526B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:31:03 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 71387402C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:31:03 +0000 (UTC)
X-FDA: 85523169606.08.7019C17
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 867C4140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:31:01 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EFA+4EDn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796790661;
	b=wr8/coPypg/QqLzCgPTWDY9sjO8y85EZsXUyAf/lxt5NxAkle3MqLz1aqCO8WGRt1QLDOA
	8Cf/GjLfO+tOybgIx6ygX8TXVzQY2w7HFE4myGDm32Zg5uNhAOHMxat+Et2RSE5jZ+wXQe
	w6eI6a/vmaslMb4W62xl6r7b4XVXM9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796790661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2Cl/FBSqhjrYBT1gMHYlPikNqyt/ZlqlKHSbsLyTeGs=;
	b=I9Ep8CgjMZ1A7tiCrQT/DD9mLDhhrZzsh/+mDjBvFQNN4U2kq5fLJ/PZr34Pto6yxUnSqU
	UdEeFMQfOKGyO6HhhiaccpP3YBfBnOzGVwK/1Gq4mqzY7dgoQgg+oTewaBqudHC6JAIxiQ
	KGddX+Uqdce1WkyMRQQj4EgUREOC5Eg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EFA+4EDn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C1706452F9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:31:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90701F00A06
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790660;
	bh=2Cl/FBSqhjrYBT1gMHYlPikNqyt/ZlqlKHSbsLyTeGs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EFA+4EDnIkSvnaqyEMDJ3eb+G8WwO2qgUnIARhHzU7pa9Kq6l1vWn8e8tw+tLclmT
	 iXw9RXB7HOnV80wQUFY+1LOlht9PpRTef8ktKXDTJnbVKyLE59W1bnsOs6hP6kgmCk
	 vjcXjIFh3bAjI+V3Zx33NQdABbhAr7OMT22hw/I0iabtru0l6A/TZLSUamspnKerp7
	 hT1TyMj3TwvKRLGrUd4Q4uYzjBPY4n2y4MM722bNUziZ+Nti2ZoovzY/h3O1JH0XqP
	 bDbX+QfEUVEFTCJLsoULS8Bjxh2gCSO+YiC+yR5amgHCAFBl3kRp919AKl9L0/n01o
	 bQAu7v4cSXSYw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so63910266b.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:31:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpGgaEbOBEboW9LrlR5sYfdZw0m61oxD5hPEBapRf+OAuQYCT8+nlvsRZ6A3YFBLpHwlYs6hCWwg==@kvack.org
X-Gm-Message-State: AB4q+uG3dnoJwhGQ0xuurMTX+Q+mCjEMciKGrWMLcpCqC8hPuYw4GnUr
	jIQ6MnauMeZujJ0droyo6XD8Lwc94wy9HXjyfIVC9w2G9gEBX0KYSuXGf+icKUVhm4RrtHbskcF
	2ht7RRxIvMh49BLZBvLA9o8BG2iom4C0=
X-Received: by 2002:a17:906:4bd9:b0:c55:4eec:57ef with SMTP id
 a640c23a62f3a-c55964478ecmr69485966b.34.1796790659503; Tue, 08 Dec 2026
 20:30:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com> <axi2jKUf0NQkPjeR@google.com>
In-Reply-To: <axi2jKUf0NQkPjeR@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 20:30:47 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
X-Gm-Features: Aa3M54roqghTKOfu-as24Yh3EQmmEoHcpX2NRIxpH-gcypAQx9d6RXEmUS63pr0
Message-ID: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: awkgawjhorztez3xk6qr6yop1oifij55
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 867C4140003
X-HE-Tag: 1796790661-53444
X-HE-Meta: U2FsdGVkX1+7//PRmtpe3yqkDq1vlzYira/hCu8tzhmu3EwGJOXpylh978eCjmXOgvF4jFmZLn9B7rY5TS9p2dY38Sosix6ZA1W3qxYg4kEg/tvseTZXKw218ClYY+FWyR6ZvG++SJ60vDYt/02882OdbEJljuRFl0AEjFRbf7d/gta6jqKTBCAK7b0rXOJeaNiOKj2KgIfOm3R5ssNRrQgLqjQvmNEY+M4nvOEDjRvi7YVkeQ2K8KvFM70dIBkGdh4AXwoqasWUihCb8bqZ5CdJnY7loUxHRQHwvAD/OaKANjUikiMEVJ1ZMRvdbfP01AMKikrga+rOTU/dkkYQWsbxcgeeaROr59+vQR9LY50oDtY1o3ZWm7GCcAhayXehjGa7WfrBq0RH0nkJRNWfTdYloBiGPVl6qmIBvDWsHDiRC08Q4dBSDzp/vk7K3y0Amk+MxnBDewoUz5W0pRUBUbOgeAt6AlIsg1Q7q7n64rDSM8M9IEZWURpcFFPYWXBtrEHLv2NTUPX0sOiy1dcG7COusGDf/S5rr3CGvqghLOk91uegephAora1xZ4ig5mWxgqpiXEkiN1S6+Gb9eObdF+35Nj9NtESgaTa9b7xf33BGTGg6c0xxtk5m7Spy1XYj+ugP9vyONRx8Pi6hL+XpTATVXYcb+mYxeK7m3+u7kcxkC+/TZ01Uw+khIhciCeCqVkDJHYFFGi9Tck8XoxMmznnfDcFO5eKXhD4cKY+z0jQOYGe2nodW7UL3IC9Dgud2C5bgysoXP7F4j6b5I75HIadxd+gRNo+pgu9N18fpuq+SLET9x2T3Y58+FSZHDCRWHdc8GBkoMYl0v8CbbUkDBRmiA1ly08K+IJdueyPXciYdhqIzoCQm0m0sn+usHsW7SFOxYymiy+HIL+fWl6Gdwz0KiHLK+UlU5HiwBhRQC7qaHX0tqWWIIaISrnL2iWx4cBnH39PUKuJ+bsWdRK
 jtcbrLRk
 izEFsvC9gR4MECyYRdx9l3E34RwPSfz6UiyuZM+X9OQaKZq4qzBMf7MnXC2VJLxMg0JHKnoHt+jo61jXpiyos4xpFtIR6Z9TX7sGzrkQau/6BHWgCugxY2/iFmRG/7HXVNdjFVWUFoc3AKHxLrhhkmqt0Bfj7SDGm+8rcYVkP/osYvry6tKm4qyGDqABGHtEbJ+C8edK2JpdjS9A0zDjy0mR1GOwTZnUyFjARuTamJCypBF1FaqzHukseLs9fC51o4Kz6DCUCEVm8mlD0ygagachCppBdqZPw3+o1QqQD35hKoBl9l+22k02WFFT4cPkXKju8AshS1XgxX9vOb/f5oOhkCqU//GJfc7yjwHR6msGG7lS3pe6nq6AHpDSG3HKYDxKgrLWaSGlBeFWyRa9+oG+aoNY8ppr01dH6KoppyaI+yjUuvDfTwTYhnh2+rNSrOrniKAsM2m94Q+nRl4qKVotbE7ylEwOI7LVGB1Olp2KQE9NLt7m3SQWbHVgFTXqT/4U+diwSJvOr2aFYs5LYRXPJHfqRlw23d5qHhizlliXvQSp1C6LWPQxGCgAb0tBNA18zGtycIKt+mNgVhKm05sgEFVbT7VJKZecGBtxMYnxY0WY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 6:03=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/08 22:47), Yosry Ahmed wrote:
> > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > Pixel 6 fragmentation numbers [2].
> > >
> > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > any automatic compaction we risk regressing memory footprint on syste=
ms
> > > that do not run a userspace compaction daemon, and on systems that do
> > > proactive swap-out without hitting memory pressure (no shrinker
> > > triggers).
> > >
> > > Replace shrinker callbacks (now removed) with deferred threshold-base=
d
> > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > configure or disable it).
> >
> > It's unfortunate that we don't have sysfs knobs for zsmalloc to set thi=
s
> > tunable there instead of doing it in zram/zswap.
>
> Yeah I also agree that zswap should have sysfs knobs, just like
> zram does :)

Zswap already has sysfs knobs. I was talking about zsmalloc. If
zsmalloc has a sysfs knob for the compaction threshold then we don't
need to have sysfs knobs in zram (and potentially zswap), right?

