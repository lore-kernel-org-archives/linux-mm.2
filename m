Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A5B4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=r2VPA59h
Received: by kanga.kvack.org (Postfix)
	id EEFE16B05B3; Thu, 24 Dec 2026 15:46:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA08C6B05B6; Thu, 24 Dec 2026 15:46:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D67FC6B05B7; Thu, 24 Dec 2026 15:46:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A635C6B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:46:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1D1B71A0C40
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:46:03 +0000 (UTC)
X-FDA: 85580058606.19.085F478
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 042F9180010
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=r2VPA59h;
	spf=pass (imf24.hostedemail.com: domain of slava@dubeyko.com designates 74.125.224.42 as permitted sender) smtp.mailfrom=slava@dubeyko.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798145161;
	b=QCYWGj6jIlBfzYl+JWXcFz4cF/ethwsikixk9884Ixf+n0UzKdIDYmWb5qtEKVGTWrgbZ9
	NHsdt2xGgGXnbuQ+/vYIt7O6EAMSWywNoNJAYMxMoZmZebMmruw1FvqfjHE0vstRTOp3qc
	6QpVpCT1XsraZ0H53FfFHkKxR1/Udtg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798145161;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
	b=jW3yUDSWWJtNE+3vM2mCEJ8mciZGRwQ+ZXOjXzFzgkNOqA7PE30QpYIYJeR3gMp8vMvnJw
	nx6pet4l/dRoScAI0aRJpLnLiEhn9ylgL7zeXPtht2f5dvAi0BtpVUnKgr6djXd1dT/QMg
	t6bAddWG4lYyVe35HT0ePM/I0cRlGZc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=r2VPA59h;
	spf=pass (imf24.hostedemail.com: domain of slava@dubeyko.com designates 74.125.224.42 as permitted sender) smtp.mailfrom=slava@dubeyko.com;
	dmarc=none
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681dc3c31ddso3000664d50.0
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145160; x=1798749960; darn=kvack.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
        b=r2VPA59hoTTa9eL9J8axBeLUmtLPpfU+JIvC0Zi7mpHyMfKFNqzmG+tPqgu5wxLsx6
         H4LzJO/SQXQq5uWUSCqk4SWmzSHGBTl0MesdWKNaJEfbwqD4/0OYqMGoHR2So8VGbWM2
         /1DAI/zT+uXkzalach2N1SDNccwus4I7gEGz6f5kabg429lslqR3/JEftwIhDRcQ2S55
         uGJnZuwt0i+ZG4trS7BPYGGfTw87JY8ksm41IltmlV7je2llRI7PaFTmAygu/DQ1ptS9
         eIzIVXLJHlTlPBWlkDClgjHLwBursN30c/rlxiqX7zAo7Z5IUbDqONQP90u6Jhgj/Kax
         2nZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145160; x=1798749960;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
        b=tzuBRwWxqGu3CEkEomKL0Uv/oNaIPsRR425wu+ged5mc8gaQM0hshFIFB3PaiA9g9y
         HY++I4fv0RdKdKpPV1hZhwe9raVb3e28lpzouGQlimbdrzm7WZl9NnLam1QurzPAmByO
         zroFzOIFnSlbmDsCl05SIT9eFCUs0mXYTt4MDimyWH5+c9fvZvghTebRwbMlEzbniGB2
         qRjqVHQ+WyHXE0eByjsn49d+WAIqtrLiPuKyrbBPpr+kvFN1Q2zE5sBzA2wFK5HNB3WY
         TJwPxYrJtIVzLXCGDQaRw4nhNlRikbcfQpE53LoEHb5aCduDvFxbYaEsQiw/QLRHcByF
         /3cA==
X-Forwarded-Encrypted: i=1; AL+hErF35iPxgmS+FMuuR8Ujn8gq8engnPVVNIpb0SZrbu70vXKjAS0ubpXwTOFRSmaNbHZfXyHJGBFUjQ==@kvack.org
X-Gm-Message-State: AB4q+uFrd5yC8xhzDC2hBDqycGJiAdgk4BWRR17hjWaseJGUxw42xngn
	34YMe0FJzvnEhuhD6XLjoGLCVSZ6ehdAl0bB0+8H3lxLSm5AWpjHEe3/tX51J+jyVAI=
X-Gm-Gg: AZFdTZc4d8tsXjcgqZwdkbtEWkqi21RfTSvKYjAaFFsuiEbAwBVw/IoFjcrejjFYhgd
	DbN4S3Pkciy0FSdHYR2DqRbQgnQQXYfzVvvYoov8dNrR1Fsj6+JCK7X/+YqgJYEli9U5g8Vmd/H
	pfZmgob7+htCoyTduCFkVX2eWzDnvWwp6X+OzsjEsyCGtgtvNiV70XgSRhydi8y+goHXSMTZehz
	ZclGGp1HZUH3FQUXTLY5UVu/LxeuH56F0pwbb2UUyB3pFtJvIxsdabpeyE16hhGzhq2piySvwLT
	U+YIFqyZ+rbVPbwLI7quGy/h+eVfzt7fSqASuwe2Zjue+t7CnuUoIeBBk03uzfhbuITbmV0qLoI
	d/pxV/7we4m+kdvWzO1JAaOC66R3sf9oo4W8LnRonOQa2ehKOa70007Mmga++X3q8gTOtw9P+NZ
	H+5utHSKX7iQegfsgnfE+EcRPHh1IkRQYXC+m+9APqFUfbbrR8W7Ie57RvoihRBgOdRPTgM05EF
	C/tWXcpLGyKJY6Wbxr3dttCGf5aFWaW7Z/UEkqK5MfWKEhu5YtwFG1NR93r+YUDrhIKapOAb9e7
	6NHsak/wTJpMiDiB6+BglYwnVwFSVGeKJaGT6rr+z+Lka5Ge/hDyS5FdcwUa3BQdwB3euh9E+gO
	x/jGXjXeIOe3lS3dO4sWecU83e9o13cshum52uzWYndp/frd4NFz/iU+eCqi/e3O2BUBjdM2wXA
	hj/eemoVQ9hgyIsQq3sHmP0UaynjBTDeQuhPu5KyAYloAESVrg9NNBEd7Lku502w==
X-Received: by 2002:a05:690e:449a:b0:681:e221:9f52 with SMTP id 956f58d0204a3-68208a9d3a8mr3036003d50.12.1798145159986;
        Thu, 24 Dec 2026 12:45:59 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6800sm7425993d50.17.2026.12.24.12.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:59 -0800 (PST)
Message-ID: <38949bb896fa5649eac4a146ee9dafc088a5bee6.camel@dubeyko.com>
Subject: Re: [PATCH v2 03/10] nilfs2: fix 32-bit truncation of directory
 page offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Thu, 24 Dec 2026 12:45:57 -0800
In-Reply-To: <20261223225121.304-4-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-4-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: mpw6z961gm4cxcsxmonozwio6etofzs7
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 042F9180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1798145160-816706
X-HE-Meta: U2FsdGVkX19rfdoZCSvRciFcR2Ig6YW6ZlpuCFx1YC3EuuwPsq0JS8z/ievEvFnnnVZ+AfnlGLdzexBtzYIRa5Faax/2nMaNqq3XeYBGe1Bg/gJRdnhvIn+LKON+kOInQ0n9+JcDX+ir0Rd/BNrwJEsVHM0C/ORh4ESnPORVudabzzqPAfFsbaUahIcKoJqonf4ra9K86f3ydrDbqImwuiLkvI9sS0qLxqaq22HmdZtVtvzBReR9mSzO1IfQq7Ugr8jiDfUDic0Z/mknxo+ll42icc9mBhRR0ulWtKjSz8Rexxt4pALZp/NJWeU4sTjZTIZJmX5s9Xhq1humu5lpquSXpT5CfaSPJo3T503jGUGgDOnypeLVs0hwWLVA8mhUaJlh8jwuVzu5cFP14528EDzMWwXM1tS9uWtBvpYlbDL8s33ZEvYkjsh9FaHVURyH0RznjKqqvWkKxSE/Xb+gfFLEJzLJX2i8CAl75ytufl3YpOnJsBJcRvlxrG8SqAEXt2Xjyu233Jd2u0p12im2hGRkdfKYXgn0bZeUSlJwDJLVaJtpW++dnz5TGdBRjmC3wCLQjKd0ICdZNuhswQqOPLsu1U+HDeEzChzin7fEF+i3oQbl7D9poQM60wpA50vLGt5JWAStTCMnNT106jp4azWOCauhtUcG58V92kox4S+6n1FWHRYotnTcHVpyIMXhzV++O7frf9xHNLqiU8bfmk/7COpC660XYPyFgg440qXpPQmG/mqg7Jncsly7H5aFAWU+ydkNFmDcICwNMbe/5InNzvyH6P8LuP33EB7N2ohi8mLQhpGllnIMl08fGf4hn0fLpM34ygDoJW8Rw5rKfJPCsFRo0q01Qs0akU9Aji3JjrOfEUtn5ZhiJwio1C/1/zieGwBeAzahzxN4vTV3+68nmvkW3ZHGdmOkQssCkMo0EqJquU3Id7V1H9XDjdHZ7L6Qb5zF4cvcRG3QPN8
 fKwYPcpE
 o8DHxiCOZ59akpLKWRPQDBgGN821Tg4jBN+aa+cqLoCRomniTFUD6VtvhURXDOCJG+y8CeRL2rD2gdDBNfXELj/Vz9rjZYPdWXuyynav4o1YqyxQ1YdnqNSA5tp7GzNEWP0TEi6mI/OMLsmNsKH8hnN5BPmrcgzbhnQ4OOv+fMgw6yX9q8hViHXzdCSDsC0OxZG+naapGL12H+dyuoC4dmDL2sXwaNw5FB16ldEgEjaxAo1HO3W0yDLjN6HSxS2fdNDggQp5rZzpHDgR5cuWgQ/HQDl9/pD8GfYfA3DODdzlfSVxdeV7hFcgZBHmlHRBQdp5yYU3ZAsvldGOLXX3ul8K+p2itqU8/ltrR/y4++BfcbWMHPgEhVUqVCnRbp4DtkgP/NelMad2r3X4/SOPz9XtLOclAQOtduGftwLkEECAs0TW07xMkyKqB5StIix7dwb7wAQYIuginoRoO+TBzHqpY9sXckL3RL/wNvJ9zFvVB26kdwqXeZEzuGU+qM3MPBQ6TW3Z7Ds86NBjRiYBEjPyrskNf6vVJQoWjaYTWN3cpl53VyArDYMBPTV4a7LKkxI9DzfjCJJ0EF4uG4bgPmt3MlDp3F37mI08K1X5Y/u+6iq96uSuQKxeXmCbCw5/+o/huHVdOsf8h8rFC3RvD8g2PeOtuCRFWCsgBpOXpOGj5azzoxNdelwaGmtX1ZX2/7G+ruGABKVP9ZgjgfqPWKUJe8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Compute the last-byte offset in u64 from one i_size_read() snapshot,
> returning zero for a page at or past EOF; the ext2 fix later in this
> series adds the same check.=C2=A0 Use i_size_read() in nilfs_check_folio(=
)
> and skip pages whose last_byte is smaller than the minimum entry size
> in
> nilfs_readdir(), nilfs_find_entry() and nilfs_empty_dir(), releasing
> the
> kmap with the original mapped address.=C2=A0 Use i_size_write() when
> nilfs_rmdir() clears the directory size so the lockless exportfs
> lookup
> path sees a consistent value.=C2=A0 Reject directory sizes that are
> negative
> or exceed s_maxbytes in nilfs_read_inode_common().=C2=A0 On a failed page
> read in nilfs_readdir(), advance ctx->pos to the next page or clamp
> it
> to i_size on the final page so ctx->pos cannot wrap in loff_t.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + (loff_t)offs with %lld instead.=
=C2=A0
> The
> Eend diagnostic also read p->inode at an offset that can be fewer
> than
> sizeof(p->inode) bytes before the folio end, crossing the folio
> boundary
> when a malformed entry stops near the page end; print only the offset
> there, as UFS does.

All these changes look correct to me, but this patch does too many
independent things now. Only the first paragraph is about the 32-bit
truncation. The rest fixes other issues, and some of them are real bugs
even without patch 10:

- the out-of-bounds read of p->inode in the Eend message,
- the race between nilfs_get_parent() and nilfs_rmdir() (see below),
- the size_t underflow of limit in nilfs_check_folio() for a folio
  beyond i_size.

Could you split it, please? Something like this:

(1) nilfs_last_byte(): the u64 arithmetic and the check for a page at
    or past EOF.
(2) nilfs_check_folio(): the limit underflow, the offset format in the
    messages, and the Eend out-of-bounds read.
(3) i_size_write() in nilfs_rmdir() together with the last_byte checks
    and the kmap release in nilfs_readdir(), nilfs_find_entry() and
    nilfs_empty_dir().
(4) The directory size check in nilfs_read_inode_common().

Then every patch can have its own Fixes tag, and (2) and (3) can go to
stable on their own. Also, please, describe nilfs2 in the commit
messages without the reference to the ext2 patch.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")

For the nilfs_last_byte() part, as I wrote for v1, the truncation
came with 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
access in nilfs_find_entry()"). Before it, last_byte was unsigned int,
and the result was correct. The other parts are from 2ba466d74ed7.

> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c=C2=A0=C2=A0 | 78 +++++++++++++++++++++++++++++++---=
-----------
> --
> =C2=A0fs/nilfs2/inode.c |=C2=A0 3 ++
> =C2=A0fs/nilfs2/namei.c |=C2=A0 2 +-
> =C2=A03 files changed, 56 insertions(+), 27 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..30e2ffc13a33 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -71,9 +71,13 @@ static inline unsigned int nilfs_chunk_size(struct
> inode *inode)
> =C2=A0 */
> =C2=A0static unsigned int nilfs_last_byte(struct inode *inode, unsigned
> long page_nr)
> =C2=A0{
> -	u64 last_byte =3D inode->i_size;
> +	loff_t size =3D i_size_read(inode);
> +	u64 last_byte;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	if (size <=3D 0 ||
> +	=C2=A0=C2=A0=C2=A0 page_nr >=3D ((u64)size + PAGE_SIZE - 1) >> PAGE_SHI=
FT)
> +		return 0;
> +	last_byte =3D (u64)size - ((u64)page_nr << PAGE_SHIFT);
> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -116,9 +120,13 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	size_t limit =3D folio_size(folio);
> =C2=A0	struct nilfs_dir_entry *p;
> =C2=A0	char *error;
> +	loff_t i_size =3D i_size_read(dir);
> =C2=A0
> -	if (dir->i_size < folio_pos(folio) + limit) {
> -		limit =3D dir->i_size - folio_pos(folio);
> +	if (i_size < folio_pos(folio) + limit) {
> +		if (i_size <=3D folio_pos(folio))
> +			limit =3D 0;
> +		else
> +			limit =3D i_size - folio_pos(folio);
> =C2=A0		if (limit & (chunk_size - 1))
> =C2=A0			goto Ebadsize;
> =C2=A0		if (!limit)
> @@ -169,16 +177,14 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lld,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) +
> (loff_t)offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);
> =C2=A0	goto fail;
> =C2=A0Eend:
> -	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> -		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lld",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + (loff_t)offs);
> =C2=A0fail:
> =C2=A0	return false;
> =C2=A0}
> @@ -256,18 +262,22 @@ static int nilfs_readdir(struct file *file,
> struct dir_context *ctx)
> =C2=A0	unsigned long n =3D pos >> PAGE_SHIFT;
> =C2=A0	unsigned long npages =3D dir_pages(inode);
> =C2=A0
> -	if (pos > inode->i_size - NILFS_DIR_REC_LEN(1))
> +	if (pos > i_size_read(inode) - NILFS_DIR_REC_LEN(1))
> =C2=A0		return 0;
> =C2=A0
> =C2=A0	for ( ; n < npages; n++, offset =3D 0) {
> =C2=A0		char *kaddr, *limit;
> =C2=A0		struct nilfs_dir_entry *de;
> =C2=A0		struct folio *folio;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		kaddr =3D nilfs_get_folio(inode, n, &folio);
> =C2=A0		if (IS_ERR(kaddr)) {
> =C2=A0			nilfs_error(sb, "bad page in #%llu", inode-
> >i_ino);
> -			ctx->pos +=3D PAGE_SIZE - offset;
> +			if (n + 1 < npages)
> +				ctx->pos =3D ((loff_t)n + 1) <<
> PAGE_SHIFT;
> +			else
> +				ctx->pos =3D i_size_read(inode);

This gives the same position as the old "ctx->pos +=3D PAGE_SIZE -
offset". ctx->pos cannot wrap here: pos is not greater than i_size,
and i_size is not greater than s_maxbytes, especially with your check
in nilfs_read_inode_common(). So, this hunk is a cleanup. I would drop
it or say so in the commit message.

> =C2=A0			return -EIO;
> =C2=A0		}
> =C2=A0		/*
> @@ -289,8 +299,12 @@ static int nilfs_readdir(struct file *file,
> struct dir_context *ctx)
> =C2=A0			ctx->pos =3D ((loff_t)n << PAGE_SHIFT) +
> offset;
> =C2=A0		}
> =C2=A0		de =3D (struct nilfs_dir_entry *)(kaddr + offset);
> -		limit =3D kaddr + nilfs_last_byte(inode, n) -
> -			NILFS_DIR_REC_LEN(1);
> +		last_byte =3D nilfs_last_byte(inode, n);
> +		if (last_byte < NILFS_DIR_REC_LEN(1)) {
> +			folio_release_kmap(folio, kaddr);
> +			continue;
> +		}
> +		limit =3D kaddr + last_byte - NILFS_DIR_REC_LEN(1);
> =C2=A0		for ( ; (char *)de <=3D limit; de =3D
> nilfs_next_entry(de)) {
> =C2=A0			if (de->rec_len =3D=3D 0) {
> =C2=A0				nilfs_error(sb, "zero-length
> directory entry");
> @@ -345,22 +359,27 @@ struct nilfs_dir_entry *nilfs_find_entry(struct
> inode *dir,
> =C2=A0	n =3D start;
> =C2=A0	do {
> =C2=A0		char *kaddr =3D nilfs_get_folio(dir, n, foliop);
> +		char *limit;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		if (IS_ERR(kaddr))
> =C2=A0			return ERR_CAST(kaddr);
> =C2=A0
> =C2=A0		de =3D (struct nilfs_dir_entry *)kaddr;
> -		kaddr +=3D nilfs_last_byte(dir, n) - reclen;
> -		while ((char *)de <=3D kaddr) {
> -			if (de->rec_len =3D=3D 0) {
> -				nilfs_error(dir->i_sb,
> -					=C2=A0=C2=A0=C2=A0 "zero-length directory
> entry");
> -				folio_release_kmap(*foliop, kaddr);
> -				goto out;
> +		last_byte =3D nilfs_last_byte(dir, n);
> +		if (last_byte >=3D reclen) {
> +			limit =3D kaddr + last_byte - reclen;
> +			while ((char *)de <=3D limit) {
> +				if (de->rec_len =3D=3D 0) {
> +					nilfs_error(dir->i_sb,
> +						=C2=A0=C2=A0=C2=A0 "zero-length
> directory entry");
> +					folio_release_kmap(*foliop,
> kaddr);
> +					goto out;
> +				}
> +				if (nilfs_match(namelen, name, de))
> +					goto found;
> +				de =3D nilfs_next_entry(de);

This fixes a real race, and I think the commit message should
explain it. nilfs_get_parent() calls nilfs_find_entry() without the
inode lock of the directory, while nilfs_rmdir() sets i_size of the
same directory to zero. Then nilfs_last_byte() returns zero, the old
code moved kaddr before the start of the page, and
folio_release_kmap() got a wrong address. On a 32-bit kernel with
HIGHMEM, this unmaps a wrong kmap slot. Together with i_size_write()
in nilfs_rmdir(), your change fixes it.

> =C2=A0			}
> -			if (nilfs_match(namelen, name, de))
> -				goto found;
> -			de =3D nilfs_next_entry(de);
> =C2=A0		}
> =C2=A0		folio_release_kmap(*foliop, kaddr);
> =C2=A0
> @@ -647,15 +666,22 @@ int nilfs_empty_dir(struct inode *inode)
> =C2=A0
> =C2=A0	for (i =3D 0; i < npages; i++) {
> =C2=A0		struct nilfs_dir_entry *de;
> +		char *limit;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		kaddr =3D nilfs_get_folio(inode, i, &folio);
> =C2=A0		if (IS_ERR(kaddr))
> =C2=A0			return 0;
> =C2=A0
> =C2=A0		de =3D (struct nilfs_dir_entry *)kaddr;
> -		kaddr +=3D nilfs_last_byte(inode, i) -
> NILFS_DIR_REC_LEN(1);
> +		last_byte =3D nilfs_last_byte(inode, i);
> +		if (last_byte < NILFS_DIR_REC_LEN(1)) {
> +			folio_release_kmap(folio, kaddr);
> +			continue;
> +		}
> +		limit =3D kaddr + last_byte - NILFS_DIR_REC_LEN(1);
> =C2=A0
> -		while ((char *)de <=3D kaddr) {
> +		while ((char *)de <=3D limit) {
> =C2=A0			if (de->rec_len =3D=3D 0) {
> =C2=A0				nilfs_error(inode->i_sb,
> =C2=A0					=C2=A0=C2=A0=C2=A0 "zero-length directory
> entry (kaddr=3D%p, de=3D%p)",
> diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
> index 2fc3adac4955..2c9dd4503485 100644
> --- a/fs/nilfs2/inode.c
> +++ b/fs/nilfs2/inode.c
> @@ -395,6 +395,9 @@ int nilfs_read_inode_common(struct inode *inode,
> =C2=A0	i_gid_write(inode, le32_to_cpu(raw_inode->i_gid));
> =C2=A0	set_nlink(inode, le16_to_cpu(raw_inode->i_links_count));
> =C2=A0	inode->i_size =3D le64_to_cpu(raw_inode->i_size);
> +	if (S_ISDIR(inode->i_mode) &&
> +	=C2=A0=C2=A0=C2=A0 (inode->i_size < 0 || inode->i_size > inode->i_sb-
> >s_maxbytes))
> +		return -EIO;

The s_maxbytes is set in init_nilfs() before any inode is read,
and i_mode is already set here, so the check is safe. A message, for
example with nilfs_warn(), would help to understand why the inode
cannot be read, but this is up to you.

> =C2=A0	if (nilfs->ns_feature_compat_ro &
> NILFS_FEATURE_COMPAT_RO_ATIME)
> =C2=A0		inode_set_atime(inode, le64_to_cpu(raw_inode-
> >i_atime),
> =C2=A0				le32_to_cpu(raw_inode-
> >i_atime_nsec));
> diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
> index 4a65f37533c9..5190111f7a85 100644
> --- a/fs/nilfs2/namei.c
> +++ b/fs/nilfs2/namei.c
> @@ -349,7 +349,7 @@ static int nilfs_rmdir(struct inode *dir, struct
> dentry *dentry)
> =C2=A0
> =C2=A0		err =3D nilfs_do_unlink(dir, dentry);
> =C2=A0		if (!err) {
> -			inode->i_size =3D 0;
> +			i_size_write(inode, 0);
> =C2=A0			clear_nlink(inode);
> =C2=A0			nilfs_mark_inode_dirty(inode);
> =C2=A0			drop_nlink(dir);

I tested the series in a KASAN/lockdep VM (x86_64) on top of
204d9a62039b. nilfs2 with 1 KiB and 4 KiB blocks:

- A directory with 3000 entries (47 pages): readdir, getdents() with a
  512-byte buffer and a seek back to the middle of the directory,
  lookups, rmdir of a non-empty and of an empty directory, and growth
  of a new directory. Everything works as before.
- open_by_handle_at() on directory handles after drop_caches, in
  parallel with mkdir/rmdir of these directories, for 30 seconds. It
  runs nilfs_get_parent() -> nilfs_find_entry() against nilfs_rmdir().
  No warnings.
- xfstests -g quick on nilfs2 shows no new failures.

I also built the series for i386 with HIGHMEM4G: vmlinux and the
modules build, no module needs a libgcc 64-bit division for
DIV_ROUND_UP_POW2(), and W=3D1 builds of fs/nilfs2, fs/ext2, fs/ufs,
fs/minix and fs/qnx6 have no warnings.

Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.

