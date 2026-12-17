Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D23E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KbrxzyOU
Received: by kanga.kvack.org (Postfix)
	id 44EC16B05B2; Thu, 17 Dec 2026 01:27:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FF8A6B05B3; Thu, 17 Dec 2026 01:27:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EF226B05B8; Thu, 17 Dec 2026 01:27:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6FF96B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:27:25 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34E6514020D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:27:25 +0000 (UTC)
X-FDA: 85552493250.29.65A542A
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3F44B1C000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:27:23 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KbrxzyOU;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797488843;
	b=zg53tktN2ThsPZJwuRr0NS3P5zsaXsydH+RWthlTqm56jefhbBb2kVHn2CO0thlSnPPmJ+
	R9P/t5maD80ne5G8AuiJA2maG+UnhFwP2WC0U6B7/DQweJlF5OfYbNGJpaMX60a+cHry+z
	gUHsJQR3hSuvYuZwS+dW1Y0/bGqYYEw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797488843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
	b=5RfxMqZjPwQnKRgNwKogC1b85zIWHN9vy9BCw0bvDZ1cgiQ1j3S3rC/hTax1+NyUufPltG
	439zSqZQEdWL9ucqQ2kSnKy6SdIn7qpWnL4szn8ubzbxrKV/NHaDoW1YzNx5XDv1n5j/xG
	NBFctl2lb5dQLKK4Bx74xBbVSkPrEGY=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KbrxzyOU;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55df91cf1e0so221261cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488842; cv=none;
        d=google.com; s=arc-20260327;
        b=gIE1eyiQqA6MTVWt1niKdCsQJ1BbamAW2Io/2mvIn2N4063FQ3hI5H9Z1kuNxqPC88
         pCNf+qyBxoqTUcXhQ8TaRUg80fw1sTIg57jz+1J3eRQwqVeFu02Qq5MxZLx2iDnYNui+
         qXS+n5ori8QAaxqX13LcD8LqjlQYkzDdadNR01OvscaEyl9rKukjbz+/u5YIwmVuMusz
         X5/ipJ0xnfsXMsCRY6kgfo6hEMiAlvL4jxyuBWmlt59R0tlo8sYrN2yS+JdrUe2XMNMY
         vKKDKIfguaZkpc9iBLqRPbP3feWY0tVJ1i2Ysdga9Sm/ukS1HfumsHhbvifv7JIJ4qhi
         WOsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        fh=F5JKmQjLmos7rumrtE8tjC0Puii+/chF7jkvsfxR9AU=;
        b=qj48ZgyvsAfXz8rasOBot9wrNZo/IVD8U4UMpkzl7oZDLY2Qy9cgDhAtGEewTaAsEV
         quFWOOL0EC3WED3R/jCDcwJXBVGGx57NjuiWQRjEmel3e9/kGDj3EO+Sg1+SqcFxln89
         k2qQMYe+mgH0UVjOYdMYOBCDaU3J+oM2sEMPSIFKGRO0nxREPCwK6swpU5V4XqVEIgyr
         yqReE+IkBJofxCwLCTSfn+lH2Q7dXhGwkMScV+EQgQZuRxI+4iDso6BAauUg2poAtIPt
         wCWkxRnHs9ezNc309dOe0yWqWfOcOwZi44gA9y823G6Is8NhEPo7aM4uoIhwYpxga5/V
         0elw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488842; x=1798093642; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=KbrxzyOUxuwfHQ4WBywq/JMHATgNllV7RVvLidBfudI+H7Lfhvu134Zy0mmVuzM8QQ
         0Ieto5tMncE+5By6O0G5kezlHNPMK23J2m2H2bVqBlauCkls8S50JVJDifTEIKYtpwsr
         LIhh3IAxvFRIgwXoJOTADlV1pMt/1i9IHonemZm7ibjEOraw83C2RGSPBprcifcBodQj
         YSVVsNCbk+fW3wv1AaadhGrwMwn6z4TBgoasS73MIKPUs3ZIu+JaAFKTA0ugXvwQvw9y
         iLAqrchfzJ4LboVUggeC5t3dMYl5UauFIcqs4b7pJcUT72xBvQ4M0e46CyDnFMmwCpWE
         xR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488842; x=1798093642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=Pa3CDd3X1PKGn6sqiSWM0Zn/WtSozDcUrvsWaGjupLGAx/cp1Y37vcNsnnrDmxl+Mk
         RucSZSxTe7mGFVG6cRxV9c+ZSuL+BqCBBQKRz0SBP3SwHcG1Xa1m3NT6zxP4okiZiqn4
         q9+zJXLKSElynhhRGHzvN81bNbe2cCdy/IFW0e1Otr4RWSRfl4JcQbeQiatzLSGpblxJ
         amRGivR4XSjXNYG+4QM5IrAfjU4k1ZeV0a0jBcY84bHQSuWrHM9oKgBqYi1ikxufR7y1
         ChcmqCgFzJGwhZT1/sScYfs5vkyXmKlShJiYsJRJAtAUFXAPsoNLQJCWEDWYTi65PWUg
         KPFw==
X-Forwarded-Encrypted: i=1; AL+hErEcDg08LivrWrekJ0TDQoAWwoxKjwZRtkmCv15DEaxjlykoXdWz144gpxygmUnd6SHtiaGeDGboog==@kvack.org
X-Gm-Message-State: AB4q+uFaHhD5147J/eZmg1h1zau3YougoXCz/trzCq3RYq1SKuLfYnBD
	5TJKrik5OwIgweS8sd8f3NorKYjPsddwDUeqZsKivXynHLpsrwXaKAZIQhctSX3UqEHxwdgdAjg
	CuQnbNMQEmFs+MMetTUzpOWxPNawFzWlG6YOXcQqW
X-Gm-Gg: AZFdTZfhD0uLhBG6V9N1E5TfvzEn/0/roXcRaOnieGNhxqQvmyEr2Jcj8kPIf5Y09is
	Km0eE4T18IPeJLr+OzRN5A+JAKnwkmJQJyyqgM1bHfBrEV3lwowcKGHLjrXnI3jRdcOwd5xDXrB
	aYfm07+RaY81BZI/fQ6bFdbZ5r+9vm9wG1i2hTBzZmH9QMEqeBOtWP7McZmUkY5hH//kzRwn2rk
	nHj8aQi1WcS98IyLaWqKCgcuccdfYo5/+O3uAaPrLB1QJv62/uGwi4qZHtGbB3m0sqHsPJ2K9Hz
	1BRMYVrxHCkJRribssDlMUjCS3OPL4OM/qqQNASwZAaGbWLmoVZv6ny0uq1lROiJV2QEhujIiG3
	OE8/HtnpRIcMY32FMl3XyIn7KOREPVLJCGF/6p63HIa/e6IsUgDQ+LTCjjq21NhoYfL9iG0BCMK
	FIFm0+G4tL+cuLq7GwBqKPGxMdlU3ASVQCEbx3JPp7l9jLW0n+K7sQu6NzSD8t5ihbKOCM
X-Received: by 2002:a05:622a:5592:b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5604a1c03d2mr7489861cf.8.1797488841892; Wed, 16 Dec 2026
 22:27:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com> <sashiko-outbox-269889@kernel.org>
In-Reply-To: <sashiko-outbox-269889@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:27:10 -0800
X-Gm-Features: Aa3M54orp5QOt8cXYMSLfbyz80qV50ZkBHz-7r9iUZnkxdxb27Geko1w64Ont68
Message-ID: <CANruzcQFt3U5emrAM5fDN840sO7Jdp6iR5A4uJrJO7TysKSnYQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: k5qmypzrfzd5t3418jhd9hyfwn49tmds
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3F44B1C000F
X-HE-Tag: 1797488843-808948
X-HE-Meta: U2FsdGVkX1+fdQTD/ehp5QYfPWeFotr6P4VN4IJgZTVSE3L0B45+rCCXP9PKtVuD3nkUkXrr7Wdzo/OTxNYjy+e8OmfiqbDBWTKKWnhDqq5zRjB7YxYrXcZe1IphVCAC1PEmIOEnSEK8XipyalxfOnlJ3EDqEp5q88xUwTLf8ymI7J+BLV/yHET1NmF3pgrEnlxk17ZgEjFYvRVVRdF31UZwRN+V6pWxrrL3u1jp7CWWbAYgeAZTUwSObwgs84l/OVrpEcGP7KDgN2Ml3L+zTc0IYELtjzO6XtKfmjJyqXuzmtlqDpuZTs3OalPigf7+qZ4McoNC3AKhlpHt8AIRrB7r6hOAf81pfdXhoTZ5ltQ4jrIWoZoGGr6I7LYm31/U/FTrgBI0b1HRUDq1n69tVJBXavCjL1Gma8C74ck1WnBAVUP950BLSyGKfsLizFWgQcEOx62XQPiL6H1Y12Eu6X2N1YwOluiXzqKkdlFV7xn6EyQ5Ce0sA1TqfN6i+mrCQnYJFQVyPeUXRFYJwiba9fJtC/XiykQAevrR4qHI8wLROIa6SEg9Ra3uY9z9wgC0Qrkw+B/eBV5bumoTjY28flmL2fcTH3okb8Go5ge/E5PKMQg+1aZCCAPCPtR96v3gFxoFpEPrekNq0n+bkMzrPabY96NW3VRnquaXfix3Jodj1yPOr+5cp6iqcCoYJWLE1+l523OETJ+A3Ao45q9NswJvpvELh7C7P6U5T6oiT9fT9kXv13FsAUZ4XaR+WSQtrhWbq7Zmub7Iy9durHwL1pJx47OyDCuJf7XU+AhO1k3VXLwTb/MbPjRkKXR2ENPvDdS7RuCYfR6kSzPA6FnhuYG5/97AzSQUSgowzMNNExBu81vNPtpWRLJvSxM4ET1w5e/aHiTu/phLcYyTECba7nXO7089bie9SytlCtL11ACCoK+R/BmiAVYr+72ZmlWbYH9I63vZaLLns48mCTF
 bKWhtdTd
 szjz5FBzgf6DLZXUUIHtsWh+3D8hZeEa8DsI6c505NuB+SS9DEToHQ3ew6SODvQlTVmhOCBOgzC5XJwovRxuBWANeaIJwcs6J4TFB0oF6RIUj59pugVQ+W5qNn9PF0HJrjyAz96vqzU2Jpn31l1rPxsCXmOEgqKRdx0kjwMrGXmCtUgIIZrwlHPqs2cxvNrfVBphXpCdWgj2yreOFVsNUaFPdiz4crEORw8ULHDRuzhYXKiS/nFdUBI9tFRDLo4uPIBw8V+PBYxS4wsmMtYQkZKpuO36xFo0qHFXDAJ+IB1K7tj80gq+mmHO/fNUb7uIbVC6qg0GVeSrGt4RdmLgw8X9veh4m0Z/Jxtj8znB5e35jfDc1yQhGAb6l6LAgXi6bN6ASjRdqrb+3NWPPUWX39JGkZKtbmnh8H8xXsNm8Zj3cOwrS+DJqfl79tRAj4rHCsbK13Pyn5eXvUkhB7zJOno/LBNYHEGp12bCscvYvI8kGlrHeAc1OhavRngYDyS+/PsLQK8sCICjFHhFt2rXBqSk+7hLm9N9W+z4zoa5b70yC0dooSy8Jos1TOF/uvNoExxWZCK1Z9zh53GTzT3zZFIi8Xv4pYtZDXfMlygtuc6Ej5wTsphC9aZUbuRNGBWzeqZM6WmS1IA3r250=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
>   character devices
> --
>
> commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
> Author: Sourav Panda <souravpanda@google.com>
>
> vfs: allow fallocate() on character devices
>
> This commit allows character devices to pass the file type check in
> vfs_fallocate() so drivers such as device-dax can implement ->fallocate()=
.
>
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..95ae2d2c1f075 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff=
_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !S_ISCHR(inode->i_mode))
> >               return -ENODEV;
> >
> >       /* Check for wraparound */
>
> [Severity: Medium]
> Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
> devices?
>
> Right after this check, vfs_fallocate() rejects requests where offset + l=
en
> exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node=
,
> file_inode(file)->i_sb is the hosting filesystem's superblock rather than
> the device itself, even in drivers like dax_open() that redirect f_mappin=
g.
>
> If a device-dax node lives on a filesystem with a smaller s_maxbytes (suc=
h
> as 1 KiB-block ext2), mmap() still allows mapping above that limit via
> file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
> ranges will fail with -EFBIG before reaching the driver.
>
> Character devices without ->fallocate() will also return -EFBIG instead o=
f
> -EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.
>
> Restricting the s_maxbytes check to regular files would leave device
> capacity checks to the driver.

That no longer applies in upcoming v2.  Following Christian's review
it goes back to letting through only character devices that implement
fallocate(), so the others get -ENODEV before this check. See:

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D5

