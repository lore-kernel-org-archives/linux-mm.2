Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DD38606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJdsoYsj
Received: by kanga.kvack.org (Postfix)
	id BD31D6B05B5; Mon, 30 Nov 2026 13:08:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B84D56B05B7; Mon, 30 Nov 2026 13:08:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A73F16B05B8; Mon, 30 Nov 2026 13:08:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4610B6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:08:44 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DDB1840BBE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:08:43 +0000 (UTC)
X-FDA: 85492570926.27.F5F52D3
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf07.hostedemail.com (Postfix) with ESMTP id CA24340005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:08:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kJdsoYsj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=souravpanda@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796062121;
	b=Evgb8Iou1ss8vudlSEyWEJPvnc+6if2jGknAhAfiD2B5aQwYJPJGpX27pVoXt3ed7byD8H
	XtRx/MOeeTeVGP8MvbPvjP3mgM4Yaox9yqouZYhrzm9MktjXeUOA0oZ3dASZ/3QOXoBTTf
	Zs+Ucl/Y5v4ZIp9Hv1IqoExXhgKf9l0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796062121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=TiYCYUM2dAlM7QepVSfaULefIFEaSJmj0/V3TOQZ1nkf9/NkoOaY8ffzaW8PAe7KXg8Scv
	PbtNVCBFz1dn83NDZCPHgfrjTQPaFL5u64HTakL2vrqrJPAzDa/MTODoh70wGbrMV3nHrA
	pTWLwyUnJIcSjvZ+GhMLIj5RNFSEN68=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kJdsoYsj;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=souravpanda@google.com
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55be673e029so2431671cf.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=QrVy6pvNrevYAOdVYETP12vkU9ySs3gYPv2xAl2uPRm4xrClOX/oNwIulieoGHECoX
         GVPjGfwb+vqqsTBWSyO9Hf9AQOF9VBXIx0uUMx9nBV9bD1JZ3tksx0eaSuLk/Y86Yc5D
         BQKisQI7osme3OzZoNUUbOI/tLt7NFNJUUc8nFXjxT1sJDRyeIIWJqfLrNgkH7a5i/7i
         RzmviK8DW8j/lNaCUDe1oxlzWFdXTRrGCZYSMz6quFDMPSvmYuq6GqhwtgvjYI4JIMXK
         s+l9+sfNE1KOdVRx1kZmk7vcpNyeLJdKqJn8m86TK3QFalTqMP3gua9kdEdLXDVVIdrk
         3I9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=c24OPXaGlJZ+3KBZ9No90JVTnEVu44kFYtlk+y49r+4=;
        b=PZwkckjpMrxyo8BKUi7tDX2yx0spFfVJ2qmTe2mLmC1Md2osAq1nrhoA8LKuXj1rfM
         TIyzepb7rNwsJdMi0dTs5h8T3uwFj29Hyg/Ym+8kporrknKV8yfslP1nmw3jk1N2ZBOU
         ezkoWvQSNDmOuOV2waCiTlSggyn7DdxTWqRgxf6npysxCOGYWDhM2cpfl1tFWYMaSt1H
         GrXARXmlX9MTlB3T6FKCqYl20s3DZMDGFPkpd28CiiUzObEBOMtwY2B2GrrrOo2wsB9U
         CMWc5j3YFwqG5RH8qwhPSgzo2GsbL7v3Jv8pbJp8Ok6jbEPwQ0b1z0oAllZB4dHeU1/t
         BVIA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=kJdsoYsjAU4fwvWvpr82ujLseF06jp5S1taKqu52bPreqy6s622YzPU+2KVB3qpig6
         iYDbl3U8knuj/kW1eBymsQ/fxym5m5LKt4c1mK32xaOOshEKqjs5MEAHmmKc6R99ylXJ
         Iy8d5xQ9Z1zmfabRlCm38wXcRvKzezH4RL4NyYP9i+Kop0znUplJq/3qiC/7t3fjv6/I
         pi++nRlUOaoVgtZ+MwWKE/BrTnwiMs03HL9ANKbJjqUiZQCKZqKKz3ttHatHZ1uy5YTL
         BLFnTRiq7vWtKpjilFnYqCx7NJSfhU6/LxPKt/nHd0QBjnaaDdEsumltPQiIV44USv3K
         442g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=VudGEB+uQmw1+a8DE/zHWFCGVB/GhCLVjjgDxQq/KSMDRecUwr/Me4RIoya9vjVflw
         6MYFcjMyyXpb5BYpQafG/I+W+kicaloLrDVWKW74QmcwQ1B9hm5vyaYWGuaHTivatWPC
         gqMuW5K4Oh24GrXUHGycn77OXDwYUwHW81tbeo0dnham1PqFmcaDbnhNyHukZ1jS0tpn
         Hv1h4P5T4aUf3/EX5+MIVexNiMpILyX1gt+ry5Dij0SvTunzg46gU4udieaqxA+xVGoG
         PzvBFt8/MExbIzzikQO9TdG1ociWcPd5k/ap3ghrbSJRbOgZ8/YKxUP0RJ2T6Hr9GFUI
         x3cQ==
X-Forwarded-Encrypted: i=1; AL+hErH2rAompeUvTN7bABzcw8IsoD8LbwD66ZWp9zaiOJ+E3UXtzwTWfkAAvRpAelZDr+DHjiaE45ZiNw==@kvack.org
X-Gm-Message-State: APuU4Z+ZIGxAPHNYn1h28lCC7zJ3u+wJuz73kmF5iA4Bq6GSOe27YGjh
	7+LWjnULfEI5X13TlnMupC65xIxrXQWi+1kSD+rYY8hRYIVzfpigEwx35QTcKhnBJLFnRvlLtLp
	kmHHJAVC6QHaXHDbuhgqgBnH/6Hum6izZ87JVbkqY
X-Gm-Gg: AZFdTZdAWpTh4jhJcPqVUavlDWayr8rDjnwXEh1JbRPo3qcoPShwNXc9ZlT0ZJfFe1o
	BuFDgSt8JfEeWro1n4qQC9D9fnswkaAyWPkCAZ6v+Q6jmVd8KTvb+iA5qSfsGJFu3N9tRplTnID
	UfbOxrWQbjdJ5z3H2K7St/EUlsDVtuz+h625+lorVoRDTdTWOn8ipzBxNC7eCiVY7rhMLstjr2U
	EOkvEAxYNSxU1vtlJpnKkbXncgtT8J4OFAxuS3RsEckfoZ2Zrv3EGfJkJXH3yO3xGYRZKXCYITs
	GjcvnQ31qXEnaz/b6Gg0W4yGyk3ZiFCVgWrRvXzIwd5oCb/ugpnCcE1IVeqYP7FsX2dJlpicgR6
	ST0YkuKwDMAAKJEoZn/WwMHTpWy56mAI7qgA8jgA+nH3ahaXzHbUE1aQTzaKdr/n3DKcFLBMFek
	bWem2ycaJlp6vcTk9LGcbiqpINdg==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: CA24340005
X-Stat-Signature: nhkpijix6eiey3ff1xh6fho5dt5d9osq
X-Rspam-User:
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796062121-581007
X-HE-Meta: U2FsdGVkX1+g8DgaxIs5X9mzPWbGCeqhOseV0MlkVnd1p/fDlil579rGmxcS+S3qg6uT5wc7r6xm8lt2tzE3kB7t4djmoJJW2Lh5V5vTHzvzAkosuVsywIrosNKyb/hudXXXpWQJiltgiiI5wARnarlJaEe+yqVYsCfZgxcuf6MN5t4ER2oTlbzwPlhxhhDl86cYhAtviyxvLO4rlB/MntUG15KRUBsf18C3X6/ru0Mfz+h9I/TxEgHyIHo8qe7ItzyawSnz5B1WLxhJDCmRepSdaz6c7duwSZ3DBMhhlvlCWTqR2qq7Jg2aAdrC4K4mAyfyk0YrEMoc9JCF2VVm4TxjssUHYF2LKVmAg3d1xrPYQAdb5vVInAjZfti/Wlwqa8ZB0peaWBRiGN1CU/9jHzxQVz5vnLhQxMcAeoHnw8D8pD4JGSQ9m9N22UNlfu2AeLhABsqtmXgNC2TrMx72/zk1iDB6/AzN4FR6RE3ABBy/kfUVEHT83ijMws58yqC8anMOPtu+9YkW/kQSHUkcYSm3RIfeYnt+ttV0vBrK+DScniwBpepQQL82NkOAbKRUcvA8Na+/uotlij8rIJYVdtjyBR0IG5aKEDUlKneVQLv3n0xrxulZMSSgD7wRcsd9wbjHC+Gs7WWCmyQJ9e5MvktPJ9RZR3b7Z1BNaGSthKPdJcd0mKMGm7jT4MA8pwhwJQKI00hJz4FYE9W7YmChQsRj6CUUm0VUUUbUbtvQSYOUuF+Y5gQdp74Ahl6S4RnIKTafK9ibAXFZ3iT5Ow2FENJR/l++/zMk14kgFGJFF8IkYhXHZIcJBprUZ4UC88zv252EAOab6uNb7C79uOxmrYV5MO4slTlMnNAqx13A33C6XsczAAOOWDDtciUmLWtyfuA3KbhbZ+4DwMxvOdb25hZIMhRXFrJHsge/6WhYTEh2KG+q8duwig7QFz0iw/2qF7qIYjv8A0hX1syVQK3
 Tg5MowBD
 6Otn0F3GOAPAKscafx0PZerJZdvMJ52bY/KpeAr+0NvV4oFFmAAF70c2YAMDxQK+xsxza/PxIkefISaG8/k+TRiOLClSBfy7Y311nUtl3UjmKPaOFpFE/3DCGOTKcMhe1VQJ3XM6PAFKUhjWAI0+UIWusIjQq96HBziol3QB+FZAlRRo/tSjIQikkdGws6HVT7VBoT4upPrJJltvFcYup2GZjidHCYp8aCy0q6OVqVlh9aoy1JfJeni1mfdoHniXSfNEsjXPyfVP57vB5Kve0w8Y2NA1sa3VhbtU7TNTTMyNe2pIKR30DdlNEBmU7H0zokIisLLs3Od7g65ADLuykUdCuy0JA/g5fe+cqtDBGKNRbz6vQCacmhPH3QT+7AcforUAzmJA6Hz4F1TtEPG5sfWzNj8uHo0yYIDWSsdpnqkflQYvD63soJLGFbzJcQ6BbUQq5wiIA/lOV5KjZbnTZcY7lHSDnuJ+oUs2DO++/2fxqQcNTpZybHsPrjEDnLjR3yg13VzdJK9AjD7g9qQsgMO3jUUb7HcmMu/BwiM7TdZDJPNhVN9W1F30QVdXJa2ETom8tthPwKunI4PF9NxR/t7l/nk2dGAkzGDdIMHej2qCyUkO1yBI7xp1hRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR

