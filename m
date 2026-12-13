Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31E3D606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th7rKgDo
Received: by kanga.kvack.org (Postfix)
	id 45A8E6B00EF; Sun, 13 Dec 2026 10:09:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4339E6B05B2; Sun, 13 Dec 2026 10:09:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36FC86B05B4; Sun, 13 Dec 2026 10:09:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AF116B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:09:56 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9543FA8D07
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:55 +0000 (UTC)
X-FDA: 85539294750.22.7231241
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id C961A180008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:09:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Th7rKgDo;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174594;
	b=fCSpDVs+rVmv2PcWbyhY8LtQa6Q5JzVVYMnLGJAGUBz49D4JtqxH4axzXg4ZuMn7oeREGS
	Bto37UYe04pjXFGuZqQwozc6sLy5zmV0Zwl+mAnEmrx9I2IOBFmIaIHe6aQPIKi2Z9nKmT
	HMe58NjxyqWsCSmm95Gy8D5HF9WgBE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174594;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CfyFYX2MUVvCfKAEOLhyktEWotQcD2T4gKXfb4cH9f4=;
	b=XY8RjKrULP+KcQxsTTxRAQykq0nWRfSdZqE04dybMnsKuG+beVPEnY6tQc7KDDx7SvW/Rm
	JvN07kImtJHdmUCvwSpmU6haklZK0kw4l7rTDc6rD5puXhyIn1bNoZt1g4fnIdiY11fXpB
	U3Xo0lhu8/LQPxMgves35KJ3En7+7V4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Th7rKgDo;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4873842D71;
	Sun, 13 Dec 2026 15:09:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F141F01563;
	Sun, 13 Dec 2026 15:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174592;
	bh=CfyFYX2MUVvCfKAEOLhyktEWotQcD2T4gKXfb4cH9f4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Th7rKgDot3qj9+Q4ME/8sPHkxQiAVBQE0bVtAu2xDfoECP8MNFuemgLu420UncKLk
	 3ospuspPyXtIaz6HATomHtzkZAGfzDOIx8pvNJKSsVA6b/RUQMJwgNDS8iOg9ikWJx
	 flIEPtAptsyym/uf4PqBWBykxNv1xOMM19k3OWLEVcHHDOrjghaiQ5zb1D1r3cdj2P
	 XDGq6xUKaU9TqwADbc8qAWPIYSPApKCzyQL7wLrv1PqTM4AqRcCKV1CWVsUBd5jloQ
	 V+wuVBZesHKlMw7nAN7i6s+gKRFM5rpWvKCzu2Jw7JOTVBNJs5sWR6nLglM0m98yQd
	 NoOX3SIQ6dShw==
Message-ID: <sashiko-outbox-266879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a
 synchronous write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Matthew Wilcox" <willy@infradead.org>, "Jens Axboe" <axboe@kernel.dk>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Miklos Szeredi" <miklos@szeredi.hu>, "Amir
 Goldstein" <amir73il@gmail.com>, "Tyler Hicks" <code@tyhicks.com>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Jan Harkes" <jaharkes@cs.cmu.edu>, "Dan
 Williams" <djbw@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, linux-cifs@vger.kernel.org, codalist@coda.cs.cmu.edu, linux-mm@kvack.org, nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212150819.32498-1-dingf3ng@gmail.com>
References: <20261212150819.32498-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 15:09:50 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C961A180008
X-Rspam-User:
X-Stat-Signature: xjartwuixgr38b8r86ymcw8xwei3og4i
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797174593-474767
X-HE-Meta: U2FsdGVkX1/41eas33F7xsPWwPEadxsmHvzwCpeiPajx9dp1rPsgrsdCOxfEu3sYtsbbU59fRCiKamKNlzbGsEkTM5mkM4JlmNOAg9ett3wal3aPNeQK3gCH2MLffpLFsVQ8E5T/5Tphhx7XGGZ8sYEorhdJ7Bmq7Zke1a5ibJTXd6RY7xv43ToX41o+4jLrb815Elf1mIylYGQOrqQMkjCOXKO6Pde17IQsug/whZAe8b36F1/lV6gKATftRzsvdGWn9xH6DM/Rflm3P+fc0yuq831/mbrAHR5bO33TrXZALvhIpnSdI1JfgQlORlHhmtqT3m+IuZDCljGrd/bdsL6ZwLcW6F249kjQ9gDoI3np4XOXAGAJOSAkRrWmymq0QYpriFWWpQmjP97ra03X0VBIUOu0FVu9ZD+mRKNP690j8Vkv4LTXbiU/9AHpeeHKNZeojYY+qR+rG1Q9+x+ADvziLrnV/MocBlRuoxqbfXbWIlKaA4fvqhoJTgTvYbSWYnwe0SwSoeKQJa3DzNEicnhgVhYEM4nRpTwl/cB49WHK7pu4w0s1pyT1pjE6viJt/c0ulliikPmmZoZo+krD5H7z30oNwmxQTMP7bwZ13ZwBrmKrF2N/2PiMwIh9IDWWw+mfKusiP+tjiW72nifSrahDqF1w8RgKKCGCItvJZ/+cMhdYDOL8EOhsZ6sdK8QmhwNd01G+Vt/6mTtrHzB4Pm7PfAkc2u0CYqP2zEGYWfcjP/tLuSkX8rja7g1XHXbmFqogUDcQfUKw4rTCoAnWNrfgWcC6BYqQilX0vDyw5NSJxU+Sd8iinagSFI75SpjS/28B7UMUY/kW12fBv3Vk/d+J/fd5dv+7ZTjlIh+ornPmJxBVvFJn570HjfgHbK2+4JcEGxMVn3a1u+bj7u2u/Ay214YWIPMDCKd0vyfIC8/d+gii0ILpn82Q31R6ym6XDFYVsuR7oZ3czNUIDDN
 Y7Ar0d5H
 egnnpn9zLQF0f7GmDep4BZMNxrTBi8pn2+i8vA4/ytww8zQOcfgB8HKszKXmp0FVeeGpPnByOeOXB8YhqpMjyjwzIzf4vd/g4W/CqpQw3wSAErvFPBxsyXtFNz7+UnhU+n1mOalzc7C4R/upLEJZXEDpTYF6CUUHCplHF701zRTCXjmGPfXIYM7+oBvaAfNzHT6BYlKyT+s33reLxn/g+ThINcrcn4+Goq9V83ETvM/SQAV43MYDRHYed1Ij9QrWuqstfIymA3Ft1Za//iNGquZO57DAsjLGI1+0tyk9I46jLoxhdDvhSw6Ut7h01SQmc6zlijOA4PyHT+6fK2iBiPd0F/0e3atbkXvqWk1D+re5GbxBXDzfdq5FHCEpTE1wy1gj00LLOiu0BDl+WEZ9bNWGqZj7YTgxex4OaoDxS0NJs+EGKFWJF9C+pAYgzjKbs8FRCmAHtKXohS2j7xBWc+MhD90OIG8EYNNPMZv6u7cSxFQJPe6kUPazfO++IYX/5PBGkWzQC8T68MmnW+WgUunl+al5+WjEjI9GvAeNpXhSU+XM62F7TVG0jpIhjL558YcLPVzHN6sgfmPEamRaJI0VAc6zUHMqZvTWQv+p3wB9WkHL3Ibl3dEc39Zj3obo/0/7zevARflct18+p6FK7x42scQQIdZ2vI59H+6FEQg8CL8ufMJ1oqI7dCz6bbN5WJZowYGXPaRWlHiGizp9rJHLjVn3aR8dgfQQBxWKJchgjLt0R6Gfyyy6FbeLbfITD+p0brFdb4ZRLV1l8OURvchbb/vW2HTgJlOBI8Pmh6b/ZXOA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nfs: nfs_write_reported() can advance f_fsync_err past an
  unreported EIO
- [Medium] overlayfs/coda: fsync can advance f_fsync_err and swallow
  writeback errors
- [Medium] fs: struct file alignment hole inflates 32-bit filp slab by
  50%
- [Low] fs: unmarked store to f_fsync_err in
  file_check_and_advance_fsync_err()
--

commit 1a3ba74af187ec7738ee76ab91bb11a3d23a7120
Author: Ding Feng <dingf3ng@gmail.com>

fs: report writeback errors to fsync after a synchronous write

This commit adds a second errseq_t cursor (f_fsync_err) to struct file so
that fsync(), fdatasync(), msync(), sync_file_range(), and async fsync
requests still report writeback errors that were already observed by a
synchronous write.

Link: https://lore.kernel.org/r/87fub75xxr.fsf@notabene.neil.brown.name

[ ... ]

> diff --git a/fs/nfs/file.c b/fs/nfs/file.c
> index 38f830a6467c9..3004c120ea21a 100644
> --- a/fs/nfs/file.c
> +++ b/fs/nfs/file.c
> @@ -734,6 +734,13 @@ static const struct vm_operations_struct nfs_file_vm=
_ops =3D {
>  	.page_mkwrite =3D nfs_vm_page_mkwrite,
>  };
> =20
> +/* fsync() does not repeat these errors after write() has reported them.=
 */
> +static void nfs_write_reported(struct file *file, int error)
> +{
> +	if (error =3D=3D -EDQUOT || error =3D=3D -EFBIG || error =3D=3D -ENOSPC)
> +		file_check_and_advance_fsync_err(file);
> +}
> +
>  ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
>  {
>  	struct file *file =3D iocb->ki_filp;
> @@ -801,8 +808,10 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct io=
v_iter *from)
>  					iocb->ki_pos - 1);
>  	}
>  	result =3D generic_write_sync(iocb, written);
> -	if (result < 0)
> +	if (result < 0) {
> +		nfs_write_reported(file, result);
>  		return result;
> +	}
> =20
>  out:
>  	/* Return error values */
> @@ -815,6 +824,7 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov=
_iter *from)
>  	case -ENOSPC:
>  		nfs_wb_all(inode);
>  		error =3D file_check_and_advance_wb_err(file);
> +		nfs_write_reported(file, error);
>  		if (error < 0)
>  			result =3D error;
>  	}

[Severity: Medium]
Can nfs_write_reported() advance file->f_fsync_err past an unreported -EIO?

nfs_end_io_write() releases inode->i_rwsem before generic_write_sync() and
file_check_and_advance_wb_err(), and file->f_lock is dropped before
nfs_write_reported() calls file_check_and_advance_fsync_err():

CPU0                                  CPU1
nfs_file_write()
  nfs_end_io_write(inode)
  file_check_and_advance_wb_err()
    (f_wb_err =3D seq1/-ENOSPC)
                                      nfs_file_write() (O_SYNC)
                                        generic_write_sync()
                                          (f_wb_err =3D seq2/-EIO)
                                        nfs_write_reported(file, -EIO)
                                          (leaves f_fsync_err behind)
  nfs_write_reported(file, -ENOSPC)
    file_check_and_advance_fsync_err()
      f_fsync_err =3D f_wb_err          <-- swallows -EIO

Because file_check_and_advance_fsync_err() unconditionally copies f_wb_err
into f_fsync_err and nfs_write_reported() discards the return value, a later
fsync() sees f_fsync_err =3D=3D f_wb_err and returns 0, losing the -EIO.

The same happens on a single thread if an earlier synchronous write left an
unreported -EIO in f_wb_err and a later generic_write_sync() fails in
pnfs_sync_inode() with -ENOSPC, -EDQUOT, or -EFBIG without updating
mapping->wb_err.

Advancing f_fsync_err under file->f_lock should check that file->f_wb_err
still encodes one of the suppressed errors (or the specific errseq_t observ=
ed
by that write).

[ ... ]

> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 7433220d4ad6c..4eb5f06b58893 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -462,7 +462,11 @@ static int ovl_fsync(struct file *file, loff_t start=
, loff_t end, int datasync)
>  		return PTR_ERR(upperfile);
> =20
>  	with_ovl_creds(file_inode(file)->i_sb)
> -		return vfs_fsync_range(upperfile, start, end, datasync);
> +		ret =3D vfs_fsync_range(upperfile, start, end, datasync);
> +	/* msync() syncs upperfile directly and must not repeat the error. */
> +	if (ret)
> +		file_check_and_advance_fsync_err(upperfile);
> +	return ret;
>  }

[Severity: Medium]
Can ovl_fsync() swallow a pending writeback error on upperfile when
vfs_fsync_range() returns an unrelated error?

If an earlier synchronous write failed with -EIO and left f_fsync_err behind
f_wb_err, and a later fsync() fails in vfs_fsync_range() with a non-writeba=
ck
error such as -EINTR or -ENOMEM, file_check_and_advance_fsync_err(upperfile)
advances f_fsync_err past the -EIO and discards it.  A subsequent msync() on
the mapped upperfile then returns 0, so neither fsync() nor msync() reports
the writeback error.

coda_fsync() has the same problem on host_file.  In ovl_fsync(), which does
not hold inode_lock(), a concurrent synchronous ovl_write_iter() can also
advance upperfile->f_wb_err to a newer -EIO before
file_check_and_advance_fsync_err() runs, dropping the newer error.

> diff --git a/fs/sync.c b/fs/sync.c
> index 4a84dd837b863..8931ac07a1860 100644
> --- a/fs/sync.c
> +++ b/fs/sync.c

[ ... ]

> +int file_check_and_advance_fsync_err(struct file *file)
> +{
> +	int err;
> +
> +	if (READ_ONCE(file->f_fsync_err) =3D=3D READ_ONCE(file->f_wb_err))
> +		return 0;
> +
> +	spin_lock(&file->f_lock);
> +	err =3D errseq_check(&file->f_wb_err, file->f_fsync_err);
> +	file->f_fsync_err =3D file->f_wb_err;
> +	spin_unlock(&file->f_lock);
> +	return err;
> +}

[Severity: Low]
Should the store to file->f_fsync_err use WRITE_ONCE()?  The lockless fast
path reads file->f_fsync_err with READ_ONCE(), so a plain assignment here
triggers a KCSAN data race when two threads call
file_check_and_advance_fsync_err() concurrently on the same open file.

[ ... ]

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5bf..b3bd78958920e 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h

[ ... ]

> @@ -1286,6 +1287,7 @@ struct file {
>  	/* --- cacheline 2 boundary (128 bytes) --- */
>  	errseq_t			f_wb_err;
>  	errseq_t			f_sb_err;
> +	errseq_t			f_fsync_err;
>  #ifdef CONFIG_EPOLL
>  	struct hlist_head		*f_ep;
>  #endif

[Severity: Medium]
Does placing f_fsync_err here inflate the filp slab object by 50% on 32-bit
SMP?

On 32-bit EABI SMP (such as ARMv7 with 64-byte L1 cache lines,
CONFIG_SECURITY, and CONFIG_EPOLL), inserting f_fsync_err before f_ep creat=
es
a 4-byte alignment hole before the 8-byte aligned f_ra union, growing
sizeof(struct file) from 128 to 136 bytes.  Because files_init() creates
__filp_cache with SLAB_HWCACHE_ALIGN, each filp slab object rounds up from
128 to 192 bytes and f_ref is pushed onto a third cache line.

Placing f_fsync_err after f_ref fills the existing 4-byte tail hole on 32-b=
it
while keeping sizeof(struct file) at 184 bytes on 64-bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150819.3249=
8-1-dingf3ng@gmail.com?part=3D1

