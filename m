Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27AB9606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDhfKnTy
Received: by kanga.kvack.org (Postfix)
	id 4DC936B05B2; Mon, 30 Nov 2026 20:17:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B4316B05B3; Mon, 30 Nov 2026 20:17:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C9926B05B4; Mon, 30 Nov 2026 20:17:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 158D26B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:17:20 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 99B4D160CD4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:17:19 +0000 (UTC)
X-FDA: 85493650998.29.30913AD
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9D36E40012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:17:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RDhfKnTy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.72 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796087837;
	b=dz8b3i1SFy/hcnSDa0Uhe3C2YtnlAcpMCQkeLOu0KHfbPLnzIlFgdV5XZ5ZkQ9adTk1YdB
	cavplpe87LJzmGpm389Ssyr/wZg+jLARuYh6pWZdquwVrNQ7NMzr9KUcCRU6ohQut/mBPi
	JdZQnCbVFbKyo+PyVlJvvtgjrEZoChY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796087837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
	b=AN2EIB+Jh5Dvf2VXAkHR97AcjW//WODaPguC/bVIX5qtLURareOiji0gwfsLQawdTvibXm
	CFzXMtH85J0eNrmwCiSaCadFWAFiBFX8xoaWKxp8cQRrG6oH3rpGS6kqccw+RfF4Q+bD18
	GVgXAAAMS9a4fqNzO3EucJXFtT4YD1Y=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RDhfKnTy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.72 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so7630368fac.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087836; cv=none;
        d=google.com; s=arc-20260327;
        b=Yg+PKLciumtTnw1pb3gXNN/nDY9a9YZdesFmUQUKCCQyhXJK9xFI70EyZK+mzA9HuD
         edWjq92PveFGWEMNS8ll3ltmZBtJ6VtY1V5AAyFVH3x8CPIcDKLa5oHdGGHs132bhApZ
         thA7jM4CGH0XayLr9znT1XH20qrOOLJbDlmq/RG643K3d6YbZGJUE7z/i9DIyarFFq/0
         0U27zhQKf7j+yPhE498Ca30Y/m/5RDMQyePp5/ObvLBEFLq9I3yryKQK5jZs0eqjVZ1y
         6YO2LsAZ848GQIMfdb5c9IFOKJ/Lfx9Jhuc+fiWFlpaX8T8Bt6fjh7yBe+Nopio0gONQ
         CH+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        fh=l5pzdII4Zm7C3TVr+PNrfqyK+KMYP5/8oMTwo5uUKf8=;
        b=BYU1KtNVLdDWxStJHErplcbzQTHvJ+APtcwI67N/vSLst/0qOjI9zTOPJt7Qnk95iU
         1OCtEFvJ4TW01iufbR9F7L/chWOGeSNLM77+PDq8Pqrhz6+hANeeAX5PrIh7CwrRqx/S
         NBIbvbcnnGoaVhbxdnqm8pMfFUy0qeydrTZQtuGnw1MIGcy5xsaom/19Zm58fyjbubVH
         DLRDhv2E3BvpvbixJzIJrt/fYori7qGcfVd5cdhMpBLH8sd3KeqAok5CJFVA7I3IXtxx
         ywobKxVZdS+Vp5dLWjd/JSS8kBqSk+8e0XN48UFpKmHXj6Azp1Rx02sHZDbpLvvZm3Wo
         zbpQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796087836; x=1796692636; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=RDhfKnTyGEmvg9PeVscWvJG6flIbURW81ZcTOiw9j/0sUmOSeiOA+V8Kze+93+K2Vw
         WEceHUwtbUSeEoDwpGMVK+VJPWTr7WIcYBvejjo86yJAPR8BTClz3MJ/p1BOsKJnNj8N
         nAVs31CWAAUNmnmyCFp1LI32dF67QlebDLw63TL7Bs8tM7jQyulmedNSHumY9OfY2Hii
         +cbXd9hFXiVhZaQJ4Vjgir78PuGhbXika1SfT9Lc26uHmaf6NBOFNjoU1WnK82a4WrGS
         nOwsOYw2O2F2JQh4aMX1IludTgf8WJ7walw4+yIdO/+n+5KU9aFXEGd3dqKmBeZou6Dr
         6X/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087836; x=1796692636;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=eGyjSq74PQF4prhmfR4ovlsVwP/qXplLC7DJBOMMTaeFOjxy6xICb7pdSVPASBlx72
         lOnlj1AjHkwd8j+ogF9F85Zp5624JlfjaLg9qgy625JNboF+USZ2qhGeUPRFlJHGjCxi
         FSDEet5/VWTdVzXNbKsgxss0cpzETn66CslJSfYLaGfb2exZi94jEhuwOklad/ODiESx
         W/F2CiDMdpXn2QWWKYN9ZBakG3fIRcKbbS09k/GjYVex+Do2e6mh7LGWleo4+UaFHb3V
         oV3yhBIwiU6/U2LZPSfBHpW4TyuRTzaolpb4eUKuWu9zTDiw6CNv94rzK2rrJMUX+dqf
         y5qw==
X-Forwarded-Encrypted: i=1; AL+hErH9jO3RSgUYAStdo3TnUjYti7Jh/gn9y0i0akrHiC0ngLgTNfkBaf4wh/FROD4KhgTxRnCr49Gf6A==@kvack.org
X-Gm-Message-State: APuU4Z8Du5R3JFR9c7ak2ahxLsdJGyTcF7FOoDcZAMFvOD0y+1Z/GG1F
	YLZDd05pfp75+OAUbIhFQKPVm5HKytYxcD1csA4beo9HDi8azdJ2s/um/j2fQ8AqDcZFgG3IRYe
	Q33HZoOtu+PHi3zG1/PNn3EF/vBh+Q0M=
X-Gm-Gg: AZFdTZfTfI3hESQzpTnnIADqO6c+p/peDmB5H49J6mnUs11RJ8zJtnBSekHh/zbpqlq
	UBBtoM5tevXMmxiDbZyhY6k3RWJaMHYBqQ1E9wx2zrX+5gxdbPkHi1rHaWWqVSo8Frb0omFmKBw
	kUDl9F3kyOe7hGCHr857Q1Q2StzvCLhr5rcUrJPqTr3qf0bAi3WMfMCV9ovVrPWVVqryHTqW3Xd
	KmODqBJAtjY2klYlhEygvNCc2Hv1Dwd79fgKrzyiUW7weRZoLUczVIt5nl6etZupBafSqHWlqfI
	GV60T3PYrA4f8K0WtlyvuJ+sFvZbqqBDDDI9+sYbHv+QhiQyoFDyYIPQvUXSiGem5ey8vQTPr0X
	5bbwGDN1uP37zUhaRPm3jv0Ov8zQLhdfQPL1UdBmAD/p8LiiQjBBfzMHHO17zpfa9HadcubOHUM
	sFr+toe/r5HwBCf75bSRBzxa61VvgVJoPmyitDEFzS3hOx3/nE
X-Received: by 2002:a05:6808:1a1f:b0:4d6:93c3:3e8e with SMTP id
 5614622812f47-57a0d2e7173mr32435081b6e.65.1796087836414; Mon, 30 Nov 2026
 17:17:16 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 20:17:13 -0500
In-Reply-To: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev> <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org> <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
 <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 20:17:13 -0500
X-Gm-Features: Aa3M54qGpN_sBHfIL4BSKOUj-Wc9DN-dVZpbUIGHOh-UTriIxULEEfVIkIiNHh8
Message-ID: <CANOyQmEAe945TGN5rNJ_tFdgF-23bx2384_mkuk_vPKp6HNxBA@mail.gmail.com>
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
To: osandov@osandov.com
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com, 
	akpm@linux-foundation.org, david@kernel.org, enderaoelyther@gmail.com, 
	joshua.hahnjy@gmail.com, kmehltretter@gmail.com, liam@infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com, 
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev, 
	zhoujinmeng@bytedance.com, ye.liu@linux.dev, linux-debuggers@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: jwhkqeumdifjkqije449owwx4uskdyfy
X-Rspamd-Queue-Id: 9D36E40012
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796087837-297357
X-HE-Meta: U2FsdGVkX19QX5nJXMiwqCtOCzgXCaKLDPzuOfMSzwSyAbkMPvnJLthBrafT+axhQHZ3tPrrdeE6yR8QNf+uMNUI6v1fICke7JMPEji7jYu35EzXd/dkZ+xLZ1GJ3Y3kj3wy2jMjjMn0ldtwoF5n8WNv6bHaaAr0Z+BpcRPd7oNdZzJe2v1p/t5Ows/dfEsx0+fVnRTJ3RISZR6IecsO5CjE/32ZdaADONulPUR97rBvyuxCmHu3q+34TUj2cAWnuindfFqotB4bGbIgEdwnf1D4zoLNYJtvVf6yQDNKPqmjKU+mWCD+lQGZKo6aNWFhUcXKIMVzaYUzkNFIcp7avEHIFdBDKVoWOMOtaL9p3HaBRwjCGrSjxyyrst3OGKy4axVWcxIDEEmBl9L1YwzBoyo0tIpoIhELSueeULYdDt7E4LOTC3GSRB0wnEQ06l49bbhxcDzaxA4Kt4hjfxdnfuwyiVC/VmDktXb7UKixfKTctJUza96PnztPTV3gcf+6QAvD6+2JSMQfwOn2GQlynljBgpTRB9XnhCH+NWUztJ4sX6dqW6eWDtO2NPwHWfamcOuaqoRSOFusEcCPvkQFewLiS4hgdgXYvihEEDL6gH1EIegHGTAuTd0IRSXx4bFoYL08qnhxZyEz0bscT0mGSUcJBP3bzDY7IamIuYo4b5anLjxytyPEga/VAP90wsiKVZ0EKmd+y9obdlzwkKXGO9oQUdkasO2NOGQGRWI2UAasfYEMzRgrW4DH4iy8HvARD3LRtsgnh6v07eXYppSdSf1+rnl7uNG0vMeF7vXBA2LIRmJT2SqJFCR+4n3FLZsd8KekMD2gV3jc+k3ISmT48T45tKNS4Sh4us1JyMGAUfQh7NeYj9t9eZXGcGtQqB2tu79mfLgGhDo0Q6qkUTxrE0zNO3NmRUvr8ZS2jBDrDzgCkFL2fXqfaHumFT3qzRSSjd8t6YgAxOSUOhIVzQb
 mJqx3xw9
 awKCYnbmjU97xXCeMHlg6I37CeCmsK1tPZ+hF0u1DYD/hW9V6AabcnPWQwYTawtU3AMphfh5Ltm+NM9y89tqilSef+IVGMsszIFZL4bVRUhPTMyyCpA6Xg9iObfnXULio0rkQQLUkJ4JaHmRc66R7sJV7WVQA9Efw0gV9N1h28xug/ghcCyprHs3bThwCehNbn3kmiBiu7Blmrc7/2qtCascJEwtdQ5+k9F6vRtRG5zDI5I8POFQLh5hhSzVT9zKyrRsIFNbfwMjlza1Ogi+3jOxMrlKIav9yBjT3K64qzo6Vnfu8NbBOT1l7w4/3rvwh413pKgSLuU20ca+f5L74ua/bPgbomWIfLu2KMHT88F6YkaUJimqkjoIACYzfOTemQLKJqCXJqay+iWy29nCXseLrm+h0uE8dQaECkXhZAYs3AGZQWA4sHYiHmsqjOI89EwHZaVM8cm+0j1nZIuXmW2gvhQlaADtIO8p6dReK0LNJAWustJfhGLb9hbiiBAWL2PMeBiIReJVyzShKy91XEJBjH/TQad+/jUrBYU/tcOMn0AlbpMyhhftBM62mp9VpWuZ9U2nLs3WmjvXjrmqqO7R/TLxLTVKpVLAeJT8qmyoXQL/IkoT0B8IcAu7frx9it10wRiAiFezYPqQDg50o+RuhQtOvC4YuV3Q7pOEn+cxvQtwn5i/pAm2id59JjXEoVCf8fG5eDS+uZtG5eKh6nAXAjf8j0MXqVV6IVFTbPS+wox3tFBISHHAP6veOFrCNSA52dG/e3IdAvfaL24a3FfjHwoYfcE9ydZq61C2ScoHrrBfq6vmc6Pn4KfS8/kpQXF87MWpL3nrj1p8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Omar,

> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

I agree with you on this.

> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree

Yep, that's also why I submitted this to tools/mm/ in the first place.
The tool seems fairly specialized, at least in its current form.

> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier

Personally, I'd be happy to maintain the script for mainline and major
kernel releases. I'm also willing to write unit tests, though that
might take a back seat when things get busy on my end.

Thanks for your perspective, Omar! These guidelines look quite
reasonable to me, and I'd be interested in hearing what others
think :)

Thanks,
Aveline Noir

On Mon, 30 Nov 2026 16:40:25 -0800, Omar Sandoval <osandov@osandov.com> wrote:
> On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> > Hi Vlastimil,
> >
> > > and automatically detecting which scheme applies (not from version, but from
> > > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > > tool does.
> >
> > LGTM! I'll work on that :)
> >
> > > IMHO it's better if the support is part of drgn itself and can be adjusted
> > > with kernel changes while still supporting older kernels at the same time,
> > > [...]
> > > the user, who doesn't need to fish for the right kernel version's scripts.
> > > Which may anyway become out of sync because nobody notices, and are only
> > > fixed in a later version.
> >
> > Regarding placement, this ties into the discussion you, Omar, and Ye had
> > back in July:
> >
> > https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> >
> > For tools closely tied to subsystem internals and accounting logic, I
> > think there is still value in keeping them in-tree alongside the kernel
> > implementation, as it can make tracking relevant changes and maintaining
> > the tools easier.
>
> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.
>
> To phrase my preferred guidelines from that message differently:
>
> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree
> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier
>
> Thanks,
> Omar

