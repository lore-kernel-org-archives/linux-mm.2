Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01BB8606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZjdiFxH
Received: by kanga.kvack.org (Postfix)
	id F264E6B05B1; Mon, 14 Dec 2026 13:35:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED7626B05B6; Mon, 14 Dec 2026 13:35:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEC796B05C7; Mon, 14 Dec 2026 13:35:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B3BD6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:35:18 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B735A40DFE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:35:17 +0000 (UTC)
X-FDA: 85543441074.18.EAA64CB
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf13.hostedemail.com (Postfix) with ESMTP id B1EC520015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EZjdiFxH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797273315;
	b=g9TFTeTIMMDoJLYvdkx4Z270IBbVkQXlAQrXQqieb27zOrnl6HaTAxgRlPfpEiRXosAnQ/
	F9YPSps6Wrf1W++TRkE8XAm/CK2MvZhyPMARcWst/lOY/DvADHQWg1aBsDXEnh2gi7H4GK
	PBZwlpk21lR9idgVxtdMe0s/08m6JKY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273315;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=c7oHhhx5O35MgxhoQwfQaTW34izMfQ5QVdxw3m3jfgG3CmuwvxY9g8bmFDN9zSGaZBQU8T
	xNA8J1R3NNKeSLQHB2Mia5v/qDhEwBGNYOs7JpJHPdfEsXxvBtQC9jwEUh5zEoR0baDTul
	RepVgQb+zpHesn0dGe58CM2yf2sYlpI=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EZjdiFxH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=souravpanda@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56020306a65so16771cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=HvpRNTQqVenmmxQoL5GocLRiVzZZscNL9JCPGkL8EwGCfOpVVkr2AuiIWaDBEMHy1T
         GgSeZm9gruZDpeumvNRk0in+gu2Fgh1NHsWz8S7+gRhNK3mYuVU6XSb7S+k06YswfD9g
         DJKRhl9SMO4p4IOi/mCAP035XBj5j7i//n9l+AjeUoNjzLseRTZi+aTpl3VTm29z16MB
         mQgX1yFRR4M/TVFVwSCjLZr8TqMY1AF/UouUnTCGsh9gc6H9q11HnnokNYFc4JvocANL
         l0L9KlOhPrJyVat5exwzhCubjh1RPUugpi+B029UTlNoa4SO1C3c1J426tFvkAnLv22m
         v4Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=jif1fL4QL02EOU8zpJ9GDeNtVWLTUQp00FuzYZWzD7M=;
        b=mddbejNW1n24yvN2tCt5yBfZqQ4QDGMaWiTjV8r1EnvK45Fno65NJYnl60KmVwLSrV
         FKC79ToEXRRnZazhjQ92ilT3yZrsTsGDviuBXzCxjU80yCRMM9pRVCsLVQRNu4zmOyJ+
         5KC4KwVY5zyZN07Zkth86ncHTZx7Z3PGRS71/do7n0R9T1uuRV8OQicHluE9WBc+R6xd
         UUi4EhhD1iWwhswPxBYC20tVvjsdziJtVs6J0mDg5Z7JmduXx4ZJfHz//RA8qJnayMRb
         LqxtfVJzzEQyKLJPzsjN4k5ERYN+cjUk+nO5W9CnBcnsGTn/6oOVvJeCFG9mGBUuhNNH
         rygA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=EZjdiFxHVw49j9JwfHmpFX2DiTl4L+4d5lJ2ep943c5kbtlCB5GN4wduyOoBF6D9bI
         ApWfeeF3NLW0K+sGl+MI+SnIzKn/F9KqF50VMGOmLcYmxa4E7b5WK/LANsVTkYMMddEz
         DVBci51bW1IkBAmcopSRX/9YvSueLQizMEJzjcM2fErQlGmZCzctjgOkvx/+wtkUMTk9
         3eSKchIv/7hw+hkvnljaLkTVHNnS91rayj8ptXIUvUgrnFUBFzb0weW+MaquEXFflh8u
         QRVWJuNBsbrtAfVm+SkTQq3IbcabOv+beupXAbgaAvq9lBxOSktav/ZmwtHOgXgufQb2
         +/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=JNvlKIF+OubSuzIefedOCPdisXWvrA2JoQCgMoIbzzVZBL7joPLjOFXEUD9nC9UC3u
         RshNIpI61GP6PCmT0JNXSK08mZu/u7HUJszoGoVdaFkP7tMwxJVFewx7grqg+ntZnkp9
         1pRkkRaleP5lG4CGEbSiUFOI/EXlflYiJgofhRsdywcJs7RMA9UnZUjwfYQu2YKd1LTy
         RFJT+lgIRT6XHMji994saUXspfx9xbOd/oNxhk2WJ0dT2dt+rY4quk8IqKuLdEOcFpWV
         shBqzzkAizkO3rkaZcJb17IkoN+f1YsYdvD7wjllo7YSOQjlK7TzIWzLmpsmsB8tzmCS
         rMlA==
X-Forwarded-Encrypted: i=1; AL+hErFcV3+y5+gylvzln7XO/5DgY73n3T6EDAfwMLvRvQAJEOdDDc/TEeYVUvwVyVH03kT/920LVphP7g==@kvack.org
X-Gm-Message-State: APuU4Z9AAX9nPdw2+auhE/4DsePPMDb9yabLj/3wDj3mG3q7/PWLjadf
	Ucr7LOmj8tnf3pyySxAK1Wbmu2bHdBV34AnyzryD3qwtVOL37FttURqRpDHfHr2Vle/XkhGDpb0
	M/inGKQLvINARWXEJU0tXiVnI7OrLvsP6n4fw/SGQ
X-Gm-Gg: AZFdTZdHBo9ZBL9/ClsGzrDTZRsP4KUFX6YvQlEgBaLfP41eCDz/scyKh6XspArr3Sg
	4UA+o1mHuAwzguKpdLAewserHdT8F0jbPNEt8c2YgCP3/21EIAqJXGgxFbzYrCqRCqQlB1vE3vr
	04hK2wVNhL5CbzTLy+4oifDGug1vznfq6AxQb1jLZBIppIkKWwmPYG7p7EIrKH1xtNlhPNAwFAQ
	ye7TciW5+aBPBNdmxPmSDwrSittrAtr0gbf//cSNTs6UYBUQXsxDOocOXs7hbXNKGp6fBfryAhG
	WQeup+1QUmT0LKcPUqZoDYmnWak5zYQ7vtADQWG/QM4tzajnOcg0xpNZkBFdZTtRivnzkb2gXb3
	j9fHC8IfC+GBxOBnxRB1PPgMlSi4eGxBzCSeKgvZGM8LRuqV0+f2KuQGAjRSBfDxCoWYxeDeo4I
	CrXKOHJ+WIKnQtAYVrpWG1SZ1K/2TTW2Pu6/5/E3TGD1OXwiU=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: p41yub6m81pk4w6xyraakrtqmuu5bd6d
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: B1EC520015
X-HE-Tag: 1797273315-36441
X-HE-Meta: U2FsdGVkX18ppBNG+zHDSIJm1RuFPFoSJtIizGH1frUy4iNDYMTfycWxJiTKsBkIPfDB4SldnxSP+WtdJfhxjEjYyrHNLuuTT6ulNMb3y0wAtvcovNJ4Cpk4zxbc9r4RXyZA7+4CvWEhbU2vmAZdtnPtXFyoS6tVxFeBtfAX6PWp714HGYNwEEf6oXvCLwBUp9zZ4EB7zvSpHCkkvu59HkFGL4G7hj6XW6IqdbD+8lypRCbdsXEBVyVewj60hqXGCFh4D4n9gf/0+Gb+Y3pKVNPTy5JRwLLA12MUxr1pOz/KAkXsUlIoJaWqh6tycUGNX0uzI5Hk93UDSjqnDnJ3zHav2xtwQmvLibWGrnMBsXTvJ30701u00qgedjCsqMDWwddzas4a4aGwzupus5a6uKnZ4FnUXCEP8CHNOQbDh5ou2PBhJ5/u4IRKkKqYJfsqSAiJSxkxbOVO3b8ghuIq6P7PASwdKaJUGUtukSZxWZkEcqicph9B3YHLmarXroWoQnL1Bm1jvriiY86cFmS9RTws9Tk3TfoE+26Cy7K5GkqFmjekxfaIRYg7RbtcXRe2z9tZ1GgUi55F/o6yRWKuw0saPYiTDLZZanUCfbzqK/yeD5Cm0bMGlA7ZnqZ/f0SoYWBjtQbnQr+P29tfanHRhiT8x692ZL3tAFpQoj/0O03CXj7y+NFlJq6O+vNS/ULEgNoEU6GLyMQMxo4iYGCpiGkeVF6/LGDddWI6UVi4jxjtpY+QK1Df0QCM6e5h3ZQJqhuPsyOjp2XBDY6H33IDm1m587AmH7+zJ55L9hjgIUjbcELDpBHeie6U2cORN1TdsoDMtOQSPLi4WJYz3OtgTKL+QDbpO+711PwLOSFw5Vc0Ui+zWpxKT37KS7BTDZJzg15UnMBJUCBE+h23n5few588CPySXF3mwtfyahAy45cq3AtwimX2vcfxGlLWX2AzB/UzbcoYO44EnJMVnHN
 dinXJ74W
 XI8sLjaT5os4kEyB7G5aTU2NcA1+LQMoiFYrvFiuxC9nKA1F2TsKbrONh28MqBtb+lvScjs7+VR7FZOeXcglMno2fI5ZMcMapolfK6UYJieUjf/CIx2qMQldgkR/FTvszI7x0UEnaPPJDDSgIYOjFAPxw5cggAVUQ4s1bQu4lpZKA10zGkdzmKdvYs49bo3DvEuKtdXW3EJjcUrzKnm5tXx0MPa/9FkojfChBCaNM+4slVpEM+bR3wAmtzXkW6Zar6M3ouEujsK0YzfyS2FASy806rCmY0zNCBg6zvVMViUqPBSoWY/Smgo9qgKzsTKoueMs9gft7J7r25oL+bEFyDQBYUYn2mypLfY36BYVjCzXqJ9xF5+QxyLHkhaG4kmqOnWeL5jRqdvPtGJvCJUPRt+Fw7TRV88cKsZrEAPJXkWrfu75MJpbAPrqMUdZ6XBhoysamjjhtDoG0H2CzKZGpxVzHfFMh4g0YCbn7c2qjNfXWPzm+3Uu+ELpTp2VVhr1siRzbZyond7/9kZ+K8w+yEE7gIWRdd9meZZ0bOvPTZMlvL/YMSt1+Q9wWMwUv0GRUrpTDesT0tpB+VpM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

