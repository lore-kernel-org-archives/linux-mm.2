Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4954606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m88bZAvy
Received: by kanga.kvack.org (Postfix)
	id B8FE26B00EF; Mon, 14 Dec 2026 05:59:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B66156B05B1; Mon, 14 Dec 2026 05:59:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7CC56B05B4; Mon, 14 Dec 2026 05:59:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7509A6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:59:06 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0F4251A032C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:59:06 +0000 (UTC)
X-FDA: 85542291492.29.0A20EE6
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf23.hostedemail.com (Postfix) with ESMTP id 22BD4140014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:59:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m88bZAvy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of elver@google.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=elver@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797245944;
	b=QyvOegp68ZBNJV3RAkUVzQgbJJ9Z2oOkdF5GU918lYh/V6vtHOiGDvOdqdcwN5uTxONX/q
	wZDfcUBOLo9/rn8FzPZ+JM3vZOGvgJv+nY5TUPR2VxAdRRzUaweto0CQku+ucL/U2rqbBF
	2391eL8+taK/n6fM+XjTFq4onHWYtlc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
	b=EbqRArM0aymMpSvedihsIyOHPItl2yjk/znzW6AzX0EvOJolz/kMtJ0hgMCXWD/gvMcZHi
	56UGbrZq+Z5b1gW7YBq7GBtWsaove6I/sTYMvixmv4hOra4BD6CsQwh/hU21SeN6iVFzIU
	LWnwP3WDrcHeGza2c5z1OooO4JFwGnw=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m88bZAvy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of elver@google.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=elver@google.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so7368356eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797245943; cv=none;
        d=google.com; s=arc-20260327;
        b=pSTtdkyTVYCi5x4lC8GPwd8wjfcHdr9j09l3iac2ZCIlhI6Ph8UT5+jxszBbPi6Y6Q
         1XDt06c6ymEtJTz3srXc18NrLWHKuZ47i+mSnbK3xFfpen+79R+gftMSSGGQnxTjiCUb
         ogmrRH9c3lMb/Ub98esLdKhxuKhWYP6I3w/EURnaS0DCFudfAK3T39EhCaswhGrFM9VA
         3AVvXlotwbcXQIFTRWuwQ+Xt7k6Zhlq5J7+v+Xb3cZ32OpKx5kIYKAcs0HiLn5mIBiW5
         B12j8WBsw0oLHyaIKicJB9ZDSO9twuwEcv7UbOhVUauyce20uzMvS7QO9PL6OrQQrPV2
         ngWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        fh=sb1SBSQaoU7QV09eUal0m9fq+YcZF2vmdTtROqOG8u0=;
        b=YzwuS8ioss4DV9Qx6ke3UwB7LVZypNu9hbIiUV17nWTOmE7eGOnRCP8ztvggybO/Q9
         m7KaTRa7DptGAN8VwuIdgLS64U6S9EyWx+bKLSskCLDXtVqt8nxACHnH2Hytb6u5BsYS
         scVTIlUnOmdqQqrn/uxseSVm2yJu7sEXdSO1Vsgsz8nbx0waNZ5dC532Xg7haqoUmfXa
         ToF6vY57RZGpMCQwMY03Og14fnXyGfCaS6XnKGQaWS+abumg+ZVZJ5GLaOkvSt5uXErt
         4iImAp0HHea00X+j5qE3kRK+qYWky2qdMMfciCueRoPqwIWyNuxViVoPkCZOMYywAQg/
         K6RA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797245943; x=1797850743; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=m88bZAvyqHhY57IqNEDWGxNjliwb+qeufk9O+QV/eKTrQUnmHr9tjJYIGZZGLCYIsZ
         grF9xTpOxQ0o0sdCsmb4mF2JnVU0v7k2fpUQ/rRUycNDjKMcZ832r5XN4gD2tlzrBfYS
         k57O5d7ND3gmMtY0LcbpuHilT4gwTaDuiCgLpwjpeHXeHsnvjVW61A6zKsmrxA7BI0Kk
         1M214EXQ5Ure8or4BDfb6V8IR72Z2CkUHne6+4efGYnpVH+UXGx8LPJjhLS0yHp5z5MJ
         X6vyR/tk993RIWi745LBiiWp0lWCgM12kgkGY13sr4q7IEv++d2WNJBf/JrJdxog4Q/r
         P3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245943; x=1797850743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=DqPEB7eVswRsLEbP9b9KS8nhGmjjfr196u5lwPe+SyzbOU5Zce/QT/rjvCWZQuawm7
         IvVluaRard0GFsIQtj8ULXW2peYOFHCsnH4A1qrL/oROp+FvOR8ojZ8mvOLwRbx2MoMI
         VasxJSjj9ae/mlQZ7zdmd1/aSLDKGTkfPUcqZ6u3xxovdQZeaiZF5/n/lskctq4AqvJn
         WaVQcG6Ap6noWB2T7nc2PgWz9wip4CKfDeYAXip+dPsvncV7NCsNE3zTt3aDdq2G1/l0
         7WwxtyNVKjeeO7HTo/ccSSk8nsKTtaSuguWiXcs4rdChe2ZCXKUC+i/GE8M2aFsDwAiS
         5wMw==
X-Forwarded-Encrypted: i=1; AL+hErEsAjEtpeDlrU6tshH71wr52bqHqc0A22qLNcODX9K53xYPTP+sCrarp2PnIgGzCqT4YS/3oaRWWQ==@kvack.org
X-Gm-Message-State: AB4q+uHbPoaC3roF1JFnUm/mCAPIC8jOHqWkgeN6tUNWlVPlFv68fuYv
	YSVXHp9dQxGJJBCOmGNosRayT+Ccx6FIj6Phlv24pkLr3HoHGUAYQ0M4wOD0Sur4nXudm6pEDxc
	MBlMhf8299E2YOJJ1XocPG8d+2ik6Q1ziXBdTtGc/
X-Gm-Gg: AZFdTZcvHHPBpHYOyS34CSUTjZrC2NrwncBXlmuTvO25Dk7Xe84L0BBWuAlslnVkYi2
	oWj8u49pvtIDo9bkwkjvrTy3rvvZ0wsYKBx9h3llYXjxDYPUztrWQjZkld/ZtfAjiiyOoHBK9pT
	90w4TXqdJkzfJiXgIMD7uvkuL3eGirMTZ3g6EMtQIBrnvfrP7ZjfNDJK0JdCpNhLwizLL+z3yBA
	dg/X5f0bV3QKH+V5cqvHtDRgWMyGANMr3JnG86L40M6GgXwDDIX+KKrddeCw9I0oYucY9xaZ2f8
	ol+3eDsxBgWxk7PC6+PkSm3Mpmrn+R/qY38mSaWDXxCgRGmbOEBUteWpks17SzapcY+viEX9qNa
	R0YZ5frmeJCp4tSLNCCU9XHNEI7hkYMR4TX6B6MI93a1A4FsVbBpicPm2PrkHv0U9Jr5ljGWBcn
	Nt9yG+3JEO1fa1tvI=
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389fc93c403mr7852923eec.16.1797245942038; Mon, 14 Dec 2026
 02:59:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com> <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
In-Reply-To: <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
From: Marco Elver <elver@google.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
X-Gm-Features: Aa3M54rbw2G12xY7Ly7_0Z1u6ZxgK9zHTt3_d6WEr3u6kDChA2d2VO8ZXfa8wXs
Message-ID: <CANpmjNOYxkEbB-SWoG7t+J9DEjMshpp2rKgLtZ4ZucVg455E5g@mail.gmail.com>
Subject: Re: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create /
 xas_find_marked (8)
To: Andrew Morton <akpm@linux-foundation.org>
Cc: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>, jack@suse.cz, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, willy@infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 22BD4140014
X-Stat-Signature: suq916cic9emgd4wqfn53hqdoqtmgqpj
X-Rspam-User:
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797245943-375872
X-HE-Meta: U2FsdGVkX1/jFESkaUO8xA9fN4iXFHaY4PEexgeodQNMhWpXZMhmEhtcEIES+4oQOAsNHid7CAxfIRdnKCo0NyO7JFK3/lLapvXnisu6ASbpphhDtaFX8812kfvJ/pKn6XjB24Zgcs5yOhwz0c7WH1hb3wmJ5ReBnQq1KXtK81L8m9jVhjAKJhpKTOekStjbDv3U71I1rDgZw+X61MVq5SMyKHnOfi2NooaZzhNNIOZ9KM3e/gwJGtxamqIA29bVrsJJbmuhlCNy1aCiGlwYGK4lNzb5qvi2jxu38haSwq6hIJ+e4ug35uzTBkYY4C1yMWTRnGlSHvm4iBfZBGj5N2yZfc5BsS0fMRiyXQpOSaB5Yo2Kr6W0zI/TU390gi5x+fkBkx2nHFjJO2kHBuLj3tBVNd22IxHnChBFXy61LxkVIy5BlrdCgGHbAJKHk27xjiAeFBH9LQnUogkaTul5yzss+iqt2k/HhMk8d4GbBZVpIXbBm56LtP3b7Y4lnD+ERZ4Kiub/GGnykeCoktLR83YrUXbNbwzH+cv/lIl/OGmC9KsvJPBMP9h5IJl8uMnStWAQm3fTrrAJDcWh4H6ALx+NuDugVHCIFzEKnJeBOjWc6u6CvMm/IkK5+iYdcVApDyCECvW3+sdqx6HGhx4KUpvQkodTbZkKW8qjQeV69ngOKRJ4wHaA6v/Bq5NJoqTVsscbeKd4W1MaxJ5ir155NTfh1RufMxDmx5Adq3UJbMng6wi5cOMX6o6SbV+HO+aoIgFI7IJNuhvA1g/OEj3ChXmDHleHHxhYHX1YUq0OExpRB06rU5U5k0Yp4S0b3809aVlXxIKzU3bzl4VhPYu2zz7HmuEUZzJGa9zJXTI7fs7c9MXhvQ/0FZ/vdUwf4Zp/J767UqzdL2fTDMqgsYt3ZKGEDM/Ff+EcYmxgflJOtQ1+PGOwROkfEn/hSDWJXcIpu3iq0g6+aVW5yZ4vNgT
 pXj2LImn
 nTyG1kg3ED3ZOswGrLgi9vzV1lX+3zIxQL8eY+ozRjHTKHbAlwGz3fe6XGXYYtVOKonfnv6txEm8S7HsYqkkv3+SN/kWbaN++SDn5SXAFHmohWVnPp5ERt+NEA1A1kmWLRDSlJuvSYwLWWUo7Yb15mU+sH5CExYZY3vAW5XbqJsuNdM0P+Z0CnzmIPJakbkTdSxWTZIIqk5fIctgE4kcsw8prjIDJvByKT/URyaiMxXZ60L5gK+eVpQ7esOO7xNs+KOGVyHOxRCdPCL5oP5ltE01AzP0o8cYhDFo/gFfxHveOdP3yNdsJipg7SgaJQnTFQ5J4pyq2b/qs2l62ydaFNVbbFb+/pG20PwgCuaUw9+Ti9gFN9dGIAziu4cf8HM0zaTpTcpLTJbxDxX9qOQT0HEyybSZrTrjRJTDwzGjGzAdhiJulE9SSlILJxZg474HurgnzMGj2Y934UkL8uB7TkmQGg1a/HK/uA1IHj1A7Lsgh9gS297Krb1F8nYBTDwcxqOlvNJ45IS3Paq0JrCutHftqrgPBY5z3tC6BRF52/S7gxz5WjIMIt3Q4WwAWHe0OZhjovffOxhY0Hx+iNEziWLVk2G7oN9x9H7Iw4LADGiccQYbvAQ0NTri4+2WQZWy5/cnYOTrAmqSraa3N+ytTldL7kiL/VoD5A3tqt6ubCrf4+fTVdQ409MvDUMc9cNZaWI90powLtRW79Q1QlF388c/ukfT6N5axmIhS3fg1ZiEqSb2QEbYLoFt3atxsmE/M7rwSRwYXP2Qnd9+Lkt+ZEXMNKcqHpKBeKKherqWtF4ZHIpWoTcALA5nV2BRr1831/ME98zfBofof/FkJouxmvo03M2GvbSQTWtHkN30MlxcBKhCCERNXlXp0TvuMLeSuOUiu2A7C2indgdAzgrtyOvCjRRkfRBYT1B7FTy2Q/VRUgsmAChz+FGJPzKt7DnqmlnCGW0cA9Zz4wIBTjdLyCDjgTmFV
 HxYinCLL
 86juysK+TATffLcTcNcJuf2xXccI5WpGAEtDqY1bU4YAUn2OsRt1TglccAZy3kqwy3O1v0ie8IqM0kKCF6iyOXipZM27Qv8oMotMIW0lJxl5O5xGa7CSsEFf5CWTuljBfKc3HJNTifCWSotnPWHlJfCy1iJFHoNF4BXdWvy+TgYYKxBYjNohIdza5iPC507zQMQ2KiV2Db3fqDctVwmZPge6ooq6JY4fAvCBfrEtH9QUH1bdPyGPJ1FSDjOsczQHdQC5Cq7CNgc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 07:30, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> On Sun, 13 Dec 2026 22:15:43 -0800 syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com> wrote:
>
> > syzbot found the following issue on:
> >
> > HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
> > git tree:       upstream
> > console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
> > dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> >
> > Unfortunately, I don't have any reproducer for this issue yet.
> >
> > Downloadable assets:
> > disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
> > vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
> > kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz
> >
> > ...
> >
> > BUG: KCSAN: data-race in xas_create / xas_find_marked
>
> Thanks.  This should be fixed by mm-stable's 1d67c218bb60 ("xarray:
> initialise the offset of a new root node").

Let's try this:

#syz fix: xarray: initialise the offset of a new root node

