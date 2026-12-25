Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68063606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 17:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHFxH+4N
Received: by kanga.kvack.org (Postfix)
	id 56C6F6B00EF; Fri, 25 Dec 2026 12:57:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51CF76B05B0; Fri, 25 Dec 2026 12:57:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40B9A6B05B2; Fri, 25 Dec 2026 12:57:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 72FE86B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 12:57:49 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D5D961A0179
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:57:48 +0000 (UTC)
X-FDA: 85583263416.23.DFC58CD
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf18.hostedemail.com (Postfix) with ESMTP id DB7481C0006
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:57:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vHFxH+4N;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of dori.hoevel@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dori.hoevel@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798221466;
	b=sGrUeF0YjcXqsxShKsVBm3IIky1Uc2Oi750hrMSkxlLwfocA8OOMsmZE54Y5HKABMZEED1
	Anws2r9thhDnSkU7QBM2xLG7NT97IF0zifMWRwcTUvtiih5VHTEGaDEs2rnnGbVGxOyy94
	mc6uGYVn6dJfSIBov8/UJjFD/ZblGKM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798221466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=blFdQDsfwOeSvlvvWZe+TgcatKcKrt5EiaxjCI4ZILU=;
	b=GaB6nnLu+CfEkXcsdXdqrn3zx1VF1WVbfZVrI0TBRpJwLedFKneUZIJbpS8/ueENXt3Qni
	vV5vHi15hfKjdYdD5bLMS6p1fNZ7C95E+qy7w3Wgm4rbqIrR6zO1khxNqUUX1U/yUW/bv/
	a7oGRYlWrzWvGIN8XYgLXhRuyYmPN9E=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vHFxH+4N;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of dori.hoevel@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dori.hoevel@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2159638a12.2
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:57:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798221464; cv=none;
        d=google.com; s=arc-20260327;
        b=rFO8FbGpatC0t5zLdfW9ywDOVE08fLEHWT3L1yasRQDHmay09cZN3FEyzv8Fq6CHCN
         7zltQm+hFddpTu+UsIYcyS/x5AmM9c1+4RxFctYjHlKrvx9mDBGUYK30AIcqRQ5ctU1t
         HT1m3Z1seUMnfnqZvKMENmocUyI7tBp1NCAqQAEWZF32Wk4fzxbDERAVYVFxaQeIkaUc
         IKU7nTB/SyeRKrZSvH2ARrdHx8mMy9MucLOwjvx9MV4zQKCbikpcQsqSDqqe8uni4tHq
         vo/ZJfBVyZ2aPM40vmjGhb2VMlWI2q8v3OSixC8CNNeA7J25EIdwvPlHUacqcvDzhtAA
         5TIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=blFdQDsfwOeSvlvvWZe+TgcatKcKrt5EiaxjCI4ZILU=;
        fh=UnVl+hM76V0sv5d3KbvKOz9gHh+XjxKNauveLvGteXI=;
        b=jScvBLnElwQYJ1hJmR5PzwehtgqQkR5oTnTezciO2Qq9O/W7K1w2qXUKSbDkst2U3/
         0Hi841usDbmALzTiOxZkkx2807vW1WtobQOh0SoJAiXyX/uLb2Tju9paYf4zxy3NRnQ6
         vCidlcPkjX3JWUHBPkS6isjLq+Grd224KZ7xSBceNQVCVYe8LDMV3bsIqm+6HHKu7yuW
         4VKxRhE7u+h7gqL8F96f7UaHURaJIGy8fNfwhGHn2omN8lTGF6u5qpBHRMzLaOowtrqY
         KMwGPsdC8ZlVv9x5u2qcv5RLBDcJsT62bRTjfIP6VhqvHTPyDkp4QuwTW865Q0u8pRA9
         KrAQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221464; x=1798826264; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blFdQDsfwOeSvlvvWZe+TgcatKcKrt5EiaxjCI4ZILU=;
        b=vHFxH+4NbCyOvk7xFdhw0GLCO4VHTtVuiIsZGw+073/gyDVxccHXRtIf92Xw1ni+BL
         UhJG8j/zewqjh5Tcwp0Y+HLmEGAoRbm8QsU5e/I/kiZq12vQxub/xXvMcPehC82vRNV6
         3TzFiAtpWmms+9qqfbmdMPVsJE4N6DxvIJC0P7dG3yomH1OQjb66kNWrYmUZ3lteUqM9
         b45a1n4QYm+EuVmIWpBdd6y7nybsDCDZLNyHpbIEwuSU4VZz5kkl9uEa146zDR0B/QYd
         /pH9FgrTe6ZV7dIJkt4q/07rN0v6oln/EbgYGTBsbVMdr6Kylp58ye+G0M2XcYNWb5l2
         BO8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221464; x=1798826264;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=blFdQDsfwOeSvlvvWZe+TgcatKcKrt5EiaxjCI4ZILU=;
        b=GkXo3qcmU8p3opmNY1MjI0GC21W4tdYuBTyM9xmA+KqfRamNheSxPaFe1Q/gLqoJEy
         AYpyQLRLie+FclKJ4SUfyRKScowGW6NPdNYmjiJVQX2erYfoCEVtdqzExypwQYPdYHMB
         RXhvo/YbXF9g1C+YhII3P8BwG9lTqQjz98X0A3qpIx8BE2q0x2gb2hp99QqvSh4E2+at
         1+CvZWllcWG1UnX0+uUsqgB9lM0t9f8Q+xAWyqW+lezSYDX9lTfOGHvv65vOhRKuwhx4
         /pKOLg+XfPAe78nMzDlY2ecBQ3c4Fm607qTGoxH1kKz5jg/+xfT07TF1g8vBIfVWbPRG
         TlQA==
X-Forwarded-Encrypted: i=1; AL+hErHmso64uXRJl2k+VwktgC57JQqZNs1NHphO50XxHSRpuPU3TzHqgvAWP+4Giclgpmcmo7fPYPWp5w==@kvack.org
X-Gm-Message-State: AB4q+uFZXDXeWNPydeD3ii8nZ+SJAyERC9u91SVu7n+KabLaTIs3xoeB
	HBr4Uwy9zscrAmjXbUmLMmns0dQ0yD+7pD4Ed7+Xdhk4opqkjrwfZxdixyEFsQo9SGbYYcFfQat
	NRKq25jr3CzJkmveam1iGHAxIbOogA8g=
X-Gm-Gg: AZFdTZfTDYeYsLSkt2ncRzk+IhG2QkMyXWzl8VHvVGBcRU3mXc1EEFvV/6fsdC5/2g5
	cGN+dMG1Yit7SKZd7YNjYnu0K6OxldDs11lDlCW1polnmWQcnxLYy/5yiA8pDIn/t/kmdH3Z7Kj
	QCEWRCR3FjU/dOsn6BpaRaO+4k9isDqkxxBbT6VLD6WxEmr/zkKOl9mr1FRocYi55685YioCGxc
	WZFmYWL/j/b28i8cSAstBR5/08DM3mnRvVJFvq2BypMmp+fnUyltNahgQgWjjqY186xrOpO4PiC
	fCBt62RwtrNNiOGYKvncvKglaI5Nj8rR1iQBeOKLLuyW2SRMLNz3HpmyJ68PhahXEDe5ENFwHFq
	xuKhJJGT0FIog+etWKDj7eoMGd+XfJ7jtC6C+FP992JA6Gl0tchfq4Da8MnlK93WZ4bvFnBFVS5
	cD4lb/yqXz7lMB+msZULZtmSuj/+xJnQrCzBdEevYmxrT6wFGPxW4h80IXCD50NBUaFZ0dLsLe1
	HrrB3k1oQNIoMQWdw==
X-Received: by 2002:a05:6a20:e212:b0:42e:1cc0:4533 with SMTP id
 adf61e73a8af0-430dd12bf28mr11858156637.24.1798221464325; Fri, 25 Dec 2026
 09:57:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: dorian hoevelmannn <dori.hoevel@gmail.com>
Date: Fri, 25 Dec 2026 18:57:31 +0100
X-Gm-Features: Aa3M54ruYtga0TX75yfR19oAizgpE2AvaUWWWtUDWqgY15y52P9NKwyT1KFGrWM
Message-ID: <CANNEG3X3LAsU0Q9afVo4SM9yDMbX7ecrKBQ_LVL9BZFst5fiOg@mail.gmail.com>
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: miklos@szeredi.hu, willy@infradead.org, ab@fmap.me
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
Content-Type: multipart/mixed; boundary="0000000000009c04cf0663790fe9"
X-Rspam-User:
X-Rspamd-Queue-Id: DB7481C0006
X-Rspamd-Server: rspam03
X-Stat-Signature: 9cte74uxfcj85c8byt36yp11pdxcr5uh
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798221465-639488
X-HE-Meta: U2FsdGVkX1/gRZgcVMpEUe6sFpR+SayhmdSiLVDsUHi2Mw+zDN2NQQ2V7amfoRCUmeAWOi3bNTXUwiyoCB2KpnRlAIxfeek6bt3HyqBVx8TQKikph9L8KX4mSuEd0D5Gg3vNkVfVBknkVZVcz7/aZw9a804x9ohsMzG1nB4XBiVmosbM6EPgNztCs/AfbyGbsKHAOsfjlZV9dR2kGLusE2y8/nqY9AjxlPERk2pRNG8kmL0Z/pW1bUrDXS0m0zlFCdvNTIuw4zNew5+kTMdmJI6clQNc2BmY2ZPgaqjWx6IUNtD/g6hUpMUis6d++herppefuAgf+KAs95kywDcY8LF3MesRv0k8SytHPZOd77ozNxv4EGZvdrCmKVZ8F82LYmyD0vPwfqkvTSb/0jeWhFEttGRAJTv7vnLqXgIO//yvhDcr/GxUpJNCKJwCDN152V1pfyPlAZ9RNABuVQ4pw5gPFMkRbxvyT1/8A+bQFkIkkt8uqQQoEY+QKm/Tazl0mgZOLsZ4KuD//+WbYqgFHbOYE7kVSE65vJhgV38Bt9oTk/CEDBDnIaXz54c8g91rgb47mFk8A8kfDNDQr9JdBqgbvSfWD2QxE/8piCH+zIuFyZVBf0p7luahk9tLhcmHJA3umsBPcF0ST79zhBoMEibkyCqVk7t1pVWzVDQUAcbE1jpGaS0rz16PisCJDK9IUG3vWi1KPLo5Bsn2joQlTpYtWGxO5SY6nc4paL+kTJCDO+JXNN3r5Wy/ODQkp9LalUXWWAR4HQRC41aug2yQgC8Y8KYQI7bKHWALBVEEUJ3IOMgODuMqxAurcD76MfkXmBBPx5vE3V/bOQ7dOvjuUxqad3MTGGsBZxnAZT4L21Oi50guooBw0ueS0jV06yOOhfwihCn2iBbCVB7TJQp9RyFqjsNNaQ6D5ixERX1ELzYCHVHgziiNNAVnfYRGz7HKk8jCun/T4rmxPUOsNc9
 Nj5A1OU7
 MReMDVLZlNLsiunTkbz8JiSJjFiElsdV79Ybpfp32sG/vM9FYxLbQpGf8/PsgdqsJkHN0/mpsIh4X71esjFFCdZJhRYcsdV7qP+Aq3pgnkAOIKUqsKAy0CxK/vAtg2HtF+nm7I5iwNL21ndZ1zshLBL++NgSUl+v41KnziObu8IX55vZ8u3zS2Y4Dcw5IGbqcnewW5nKugROGw8wSx/88F+476Rbgvw3RbzksQW1kXKvBspKB/keeqTdCg1opspxYXYnSwFH6aZEsiZqKO0m4fmo6B64MBpR6DY+cgkarGevtcA5wLTwV5BMGw5lWfIG+ihCuGKX5jSxY2yM7BBDdHhHQtQTfn9Xg7OIWdjguQR7HvZ0EFO8M/BFFFvMK/IHIEUJ0mTRgVQZjmgtuuxVNPY4kmI33oMo3/TxPBKmZ2N947gPwjGEP/V8hnTL5lIn9WZ+DfUnHy7ZWOS/Pz2e16f1jTX9Kh5Q+ABAQ8fwBGsj+MzA5YCpn3DwwihTdYjG1Okk795FXNhFk3tbLedzRCGVpxsm6LkLTevDViVDfeoTDQfLYYdp4OP1lC9Q+3MAG8AYj54CeNiX7IiRZgSEB2jLWmbjR9ONvqXoEiZBmHjDYzEimBUhkpS8IuUMe1+DWxmMsoZVDjKTgdXxA+ewfaATNhfmy2QSgO5QSDhtypVy1QIPXrlmAa7XtjVGsL0whqtTNHWE1uNhbmVC4ZCzH9F8H9C9k7svT6LJz0t6Sa4zGkLjNeFiIJ3mNsvYKdaOsdBqtk9g1AMgmup95Dxg/Ufuep7yJJ87lXBkwtGds+EphjqIx4T14Ug5tRJHsZjnHsMlTH0pznB9b9NrocejHBq9IPZDsHm2crHCXWXyjRWzx1/G6Dwoosfd2HsLcVSRkaubwFnU8o+htMSr3VmoMNUbjpkXUPAXko/eEtzZEpA9lgEibkeJbnYAgADrmn3vuqHvWd7Y5/cn71CD49ulmmLBUdFeG
 oFIBxtMF
 weEKGNwaD+3/s5YbXgbRK16e/6pMMriNzjFpE3rLQvGa7Sl8luGX0iCRh5vxGCn3miuGqQvXNYTUNMxCek3gdof5PtsmZsaDUkWzYJLpstBT80BuEFwX0We9JKFPRqDqUNo8ISdRU17N0i1jKOq61DsS7wJ6egPYD+OzZumJyvagmWmdhABQmp6B4/XdQ/cByTjq+t1nWduK2dNBOmQOPDjl62I84hCeM3xjuFUvz45KisZJjA6BgkwbsdM7/Sdhw7owLTGmD4J6egMboK5uImKcGOgN3Vu4zCPSsnBe1Wmyysq12Liobw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000009c04cf0663790fe9
Content-Type: multipart/alternative; boundary="0000000000009c04cd0663790fe7"

--0000000000009c04cd0663790fe7
Content-Type: text/plain; charset="UTF-8"

Hi,

This is an answer to
https://lore.kernel.org/linux-fsdevel/ajGabryrn7A2VUAq@casper.infradead.org/

We see the same zeros with sshfs, so I tried the two changes from this
thread together on 7.4: drop the page before i_size is raised, and let
filemap_read() try again if the folio was dropped. They work, and also fix
two cases that were not mentioned here.

The attached grow.c serves one file from /dev/fuse. It has 1000 bytes and
then 3000 on the server, never a zero byte, and statx(AT_STATX_FORCE_SYNC)
tells the kernel. How often there were zeros in 1000 rounds, on 7.4 with 4
CPUs:

                                                 7.4   +fuse    +mm   +both
  1 READ under way, answered with 1000 bytes    1000       0   1000       0
  2 page in the cache, one reader                997       0    998       0
  3 READ under way, answered with 3000 bytes,
    the kernel learns 2000 and 3000 meanwhile   1000       0    999       0
  4 first byte written through a shared
    mapping: zeros in the file on the server    1000       0   1000       0

  2 with 8 readers                                 -    9.7%   100%      0%

(The last line: 30000 rounds with +fuse and +both, 5000 with +mm.) Debian's
6.12.115 gives the same as 7.4 without the patch.

The zeros in case 4 are not only read, they overwrite data on the server:
the page with the old EOF is dirty through a shared mapping,
fuse_change_attributes() raises i_size, and then invalidate_inode_pages2()
writes the page back up to the new size. If the page is written back before
i_size is raised, it is cut at the old size.

Case 3 comes from truncate_pagecache(inode, attr->size) after fi->lock is
dropped. If the file has grown again by then, it zeroes the end of a page
that has been read with the newer data. When the size grows, there is
nothing to truncate.

The last line of the table is the window that Miklos described: a reader
has the folio, but has not looked at i_size yet. It needs the check in
filemap_read(). With one reader I did not hit it.

The change in fs/fuse is close to Nikolay's patch from April. The
differences: it checks attr_version and FUSE_I_SIZE_UNSTABLE again before
it sets any attribute, and truncates only if the file has become smaller.
It does not take the inode lock. It also does this with
FUSE_EXPLICIT_INVAL_DATA, as the zeros do not come from the server; so it
should cover "fuse: clear the old EOF tail on getattr size growth" (
20261128111532.3209985-1-shawnq1@163.com) too, but I have not run that test.

Tested with the reproducer, fsx (20000 operations, three seeds, on two
libfuse passthrough file systems) and four of the fuse selftests, also with
PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM: no failure and no warning.
Not tested: the rest of xfstests, large folios as the page with the old
EOF, virtiofs, DAX, other architectures, and what the check in
filemap_read() costs.

With sshfs on 7.4 (files that grow on the server every 2 ms, eight readers,
a test version that looks at the size at each open), 138 of 1,839,944 reads
had zeros; with both changes 0 of 1,890,551, at about the same number of
reads per second.

NFS, 9p and SMB raise i_size before they invalidate, too. The change in
filemap_read() alone does not help them.

grow.c has a fifth case, which this patch does not change: a WRITE that
extends the file is under way, another program opens and reads the file,
and after write() has returned, reads give zeros until the page is dropped.
No growth on the server is needed. David Crawshaw's series (
20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev) fixes that here: 1000 of
1000 without, 0 with its first patch.

The reproducer (one file, no libfuse; it runs in a user namespace) and the
patch are attached.

AI tools were used in finding this and in preparing the patch.

--0000000000009c04cd0663790fe7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:arial,helvetica,sans-serif;font-size:small;color:#000000">Hi,<br><=
br>This is an answer to <a href=3D"https://lore.kernel.org/linux-fsdevel/aj=
Gabryrn7A2VUAq@casper.infradead.org/">https://lore.kernel.org/linux-fsdevel=
/ajGabryrn7A2VUAq@casper.infradead.org/</a><br><br>We see the same zeros wi=
th sshfs, so I tried the two changes from this thread together on 7.4: drop=
 the page before i_size is raised, and let filemap_read() try again if the =
folio was dropped. They work, and also fix two cases that were not mentione=
d here.<br><br>The attached grow.c serves one file from /dev/fuse. It has 1=
000 bytes and then 3000 on the server, never a zero byte, and statx(AT_STAT=
X_FORCE_SYNC) tells the kernel. How often there were zeros in 1000 rounds, =
on 7.4 with 4 CPUs:<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A07.4 =C2=A0 +fuse =C2=A0=
 =C2=A0+mm =C2=A0 +both<br>=C2=A0 1 READ under way, answered with 1000 byte=
s =C2=A0 =C2=A01000 =C2=A0 =C2=A0 =C2=A0 0 =C2=A0 1000 =C2=A0 =C2=A0 =C2=A0=
 0<br>=C2=A0 2 page in the cache, one reader =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0997 =C2=A0 =C2=A0 =C2=A0 0 =C2=A0 =C2=A0998 =C2=
=A0 =C2=A0 =C2=A0 0<br>=C2=A0 3 READ under way, answered with 3000 bytes,<b=
r>=C2=A0 =C2=A0 the kernel learns 2000 and 3000 meanwhile =C2=A0 1000 =C2=
=A0 =C2=A0 =C2=A0 0 =C2=A0 =C2=A0999 =C2=A0 =C2=A0 =C2=A0 0<br>=C2=A0 4 fir=
st byte written through a shared<br>=C2=A0 =C2=A0 mapping: zeros in the fil=
e on the server =C2=A0 =C2=A01000 =C2=A0 =C2=A0 =C2=A0 0 =C2=A0 1000 =C2=A0=
 =C2=A0 =C2=A0 0<br><br>=C2=A0 2 with 8 readers =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 - =C2=A0 =C2=A09.7% =C2=A0 100% =C2=A0 =C2=A0 =C2=A00%<br><br>(T=
he last line: 30000 rounds with +fuse and +both, 5000 with +mm.) Debian&#39=
;s 6.12.115 gives the same as 7.4 without the patch.<br><br>The zeros in ca=
se 4 are not only read, they overwrite data on the server: the page with th=
e old EOF is dirty through a shared mapping, fuse_change_attributes() raise=
s i_size, and then invalidate_inode_pages2() writes the page back up to the=
 new size. If the page is written back before i_size is raised, it is cut a=
t the old size.<br><br>Case 3 comes from truncate_pagecache(inode, attr-&gt=
;size) after fi-&gt;lock is dropped. If the file has grown again by then, i=
t zeroes the end of a page that has been read with the newer data. When the=
 size grows, there is nothing to truncate.<br><br>The last line of the tabl=
e is the window that Miklos described: a reader has the folio, but has not =
looked at i_size yet. It needs the check in filemap_read(). With one reader=
 I did not hit it.<br><br>The change in fs/fuse is close to Nikolay&#39;s p=
atch from April. The differences: it checks attr_version and FUSE_I_SIZE_UN=
STABLE again before it sets any attribute, and truncates only if the file h=
as become smaller. It does not take the inode lock. It also does this with =
FUSE_EXPLICIT_INVAL_DATA, as the zeros do not come from the server; so it s=
hould cover &quot;fuse: clear the old EOF tail on getattr size growth&quot;=
 (<a href=3D"mailto:20261128111532.3209985-1-shawnq1@163.com">2026112811153=
2.3209985-1-shawnq1@163.com</a>) too, but I have not run that test.<br><br>=
Tested with the reproducer, fsx (20000 operations, three seeds, on two libf=
use passthrough file systems) and four of the fuse selftests, also with PRO=
VE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM: no failure and no warning. Not=
 tested: the rest of xfstests, large folios as the page with the old EOF, v=
irtiofs, DAX, other architectures, and what the check in filemap_read() cos=
ts.<br><br>With sshfs on 7.4 (files that grow on the server every 2 ms, eig=
ht readers, a test version that looks at the size at each open), 138 of 1,8=
39,944 reads had zeros; with both changes 0 of 1,890,551, at about the same=
 number of reads per second.<br><br>NFS, 9p and SMB raise i_size before the=
y invalidate, too. The change in filemap_read() alone does not help them.<b=
r><br>grow.c has a fifth case, which this patch does not change: a WRITE th=
at extends the file is under way, another program opens and reads the file,=
 and after write() has returned, reads give zeros until the page is dropped=
. No growth on the server is needed. David Crawshaw&#39;s series (<a href=
=3D"mailto:20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev">20261210-b4-f=
use-wt-eof-v2-0-9d4e15c43dae@exe.dev</a>) fixes that here: 1000 of 1000 wit=
hout, 0 with its first patch.<br><br>The reproducer (one file, no libfuse; =
it runs in a user namespace) and the patch are attached.<br><br>AI tools we=
re used in finding this and in preparing the patch.</div></div>
</div>

--0000000000009c04cd0663790fe7--
--0000000000009c04cf0663790fe9
Content-Type: text/x-patch; charset="US-ASCII"; name="fuse-zeros.patch"
Content-Disposition: attachment; filename="fuse-zeros.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my3al5qe0>
X-Attachment-Id: f_my3al5qe0

LS0tIGEvZnMvZnVzZS9pbm9kZS5jCisrKyBiL2ZzL2Z1c2UvaW5vZGUuYwpAQCAtMzUyLDcgKzM1
Miw5IEBACiAJdTMyIGNhY2hlX21hc2s7CiAJbG9mZl90IG9sZHNpemU7CiAJc3RydWN0IHRpbWVz
cGVjNjQgb2xkX210aW1lOworCWJvb2wgZHJvcHBlZCA9IGZhbHNlOwogCityZXRyeToKIAlzcGlu
X2xvY2soJmZpLT5sb2NrKTsKIAkvKgogCSAqIEluIGNhc2Ugb2Ygd3JpdGViYWNrX2NhY2hlIGVu
YWJsZWQsIHdyaXRlcyB1cGRhdGUgbXRpbWUsIGN0aW1lIGFuZApAQCAtMzc4LDExICszODAsMjYg
QEAKIAkJcmV0dXJuOwogCX0KIAorCS8qCisJICogVGhlIGZpbGUgaGFzIGdyb3duIG9uIHRoZSBz
ZXJ2ZXIuICBUaGUgcGFnZSB3aXRoIHRoZSBvbGQgRU9GIGlzCisJICogZmlsbGVkIHVwIHdpdGgg
emVyb3M6IGRyb3AgaXQgYmVmb3JlIGlfc2l6ZSBtYWtlcyB0aGVtIHZpc2libGUsIGFuZAorCSAq
IHdyaXRlIGl0IGJhY2ssIGlmIGl0IGlzIGRpcnR5LCB3aGlsZSBpX3NpemUgc3RpbGwgY3V0cyB0
aGVtIG9mZi4KKwkgKiBXaG9ldmVyIHJlYWRzIHRoZSBwYWdlIGFnYWluIGdldHMgdGhlIG5ldyBk
YXRhIGZyb20gdGhlIHNlcnZlci4KKwkgKi8KKwlvbGRzaXplID0gaW5vZGUtPmlfc2l6ZTsKKwlp
ZiAoIWRyb3BwZWQgJiYgIWNhY2hlX21hc2sgJiYgU19JU1JFRyhpbm9kZS0+aV9tb2RlKSAmJiBv
bGRzaXplICYmCisJICAgIGF0dHItPnNpemUgPiBvbGRzaXplICYmICFGVVNFX0lTX0VYVE1BUF9E
QVgoaW5vZGUpKSB7CisJCXNwaW5fdW5sb2NrKCZmaS0+bG9jayk7CisJCWludmFsaWRhdGVfaW5v
ZGVfcGFnZXMyX3JhbmdlKGlub2RlLT5pX21hcHBpbmcsCisJCQkJCSAgICAgIG9sZHNpemUgPj4g
UEFHRV9TSElGVCwgLTEpOworCQlkcm9wcGVkID0gdHJ1ZTsKKwkJZ290byByZXRyeTsKKwl9CisK
IAlvbGRfbXRpbWUgPSBpbm9kZV9nZXRfbXRpbWUoaW5vZGUpOwogCWZ1c2VfY2hhbmdlX2F0dHJp
YnV0ZXNfY29tbW9uKGlub2RlLCBhdHRyLCBzeCwgYXR0cl92YWxpZCwgY2FjaGVfbWFzaywKIAkJ
CQkgICAgICBldmljdF9jdHIpOwogCi0Jb2xkc2l6ZSA9IGlub2RlLT5pX3NpemU7CiAJaWYgKG9s
ZHNpemUgIT0gYXR0ci0+c2l6ZSAmJiAhZnVzZV9zaXplX2NoYW5nZV9hbGxvd2VkKGlub2RlKSkg
ewogCQlzcGluX3VubG9jaygmZmktPmxvY2spOwogCQlyZXR1cm47CkBAIC00MDAsNyArNDE3LDgg
QEAKIAkJYm9vbCBpbnZhbCA9IGZhbHNlOwogCiAJCWlmIChvbGRzaXplICE9IGF0dHItPnNpemUp
IHsKLQkJCXRydW5jYXRlX3BhZ2VjYWNoZShpbm9kZSwgYXR0ci0+c2l6ZSk7CisJCQlpZiAoYXR0
ci0+c2l6ZSA8IG9sZHNpemUpCisJCQkJdHJ1bmNhdGVfcGFnZWNhY2hlKGlub2RlLCBhdHRyLT5z
aXplKTsKIAkJCWlmICghZmMtPmV4cGxpY2l0X2ludmFsX2RhdGEpCiAJCQkJaW52YWwgPSB0cnVl
OwogCQl9IGVsc2UgaWYgKGZjLT5hdXRvX2ludmFsX2RhdGEpIHsKLS0tIGEvbW0vZmlsZW1hcC5j
CisrKyBiL21tL2ZpbGVtYXAuYwpAQCAtMjkwMyw2ICsyOTAzLDE3IEBACiAKIAkJCWNvcGllZCA9
IGNvcHlfZm9saW9fdG9faXRlcihmb2xpbywgb2Zmc2V0LCBieXRlcywgaXRlcik7CiAKKwkJCS8q
CisJCQkgKiBJZiBhIGZpbGUgaGFzIGdyb3duIG9uIGEgc2VydmVyLCB0aGUgZmlsZSBzeXN0ZW0K
KwkJCSAqIGRyb3BzIHRoZSBmb2xpbyB3aXRoIHRoZSBvbGQgRU9GIGJlZm9yZSBpdCB1cGRhdGVz
CisJCQkgKiBpX3NpemUuICBUaGVuIHdlIG1heSBoYXZlIGNvcGllZCB0aGUgemVyb3MgYWZ0ZXIg
dGhlCisJCQkgKiBvbGQgRU9GOiByZWFkIGFnYWluLgorCQkJICovCisJCQlpZiAodW5saWtlbHko
IVJFQURfT05DRShmb2xpby0+bWFwcGluZykpKSB7CisJCQkJaW92X2l0ZXJfcmV2ZXJ0KGl0ZXIs
IGNvcGllZCk7CisJCQkJYnJlYWs7CisJCQl9CisKIAkJCWFscmVhZHlfcmVhZCArPSBjb3BpZWQ7
CiAJCQlpb2NiLT5raV9wb3MgKz0gY29waWVkOwogCQkJbGFzdF9wb3MgPSBpb2NiLT5raV9wb3M7
Cg==
--0000000000009c04cf0663790fe9
Content-Type: text/x-csrc; charset="US-ASCII"; name="grow.c"
Content-Disposition: attachment; filename="grow.c"
Content-Transfer-Encoding: base64
Content-ID: <f_my3al8ir1>
X-Attachment-Id: f_my3al8ir1

LyogZ3Jvdy5jOiBhIGZpbGUgZ3Jvd3Mgb24gdGhlIHNlcnZlciBvZiBhIEZVU0UgZmlsZSBzeXN0
ZW07IGRvIHByb2dyYW1zIGdldCB6ZXJvcyBpbnN0ZWFkIG9mIHRoZSBuZXcgZGF0YT8gIE5vIGxp
YmZ1c2U6IHRoaXMgaXMgc2VydmVyIGFuZCBjbGllbnQuCiAqIGNjIC1PMiAtcHRocmVhZCAtbyBn
cm93IGdyb3cuYyAmJiB1bnNoYXJlIC1Vcm0gLS1wcm9wYWdhdGlvbiBzbGF2ZSAuL2dyb3cgW3Jv
dW5kc10gW2Nhc2VdIFtyZWFkZXJzIGluIGNhc2UgMl0gICAgICAob3IgYXMgcm9vdCkKICogVGhl
IGZpbGUgaG9sZHMgbm8gemVybyBieXRlLiAgSXQgaGFzIDEwMDAgYnl0ZXMsIHRoZW4gMzAwMCBv
biB0aGUgc2VydmVyLCB0aGVuIHN0YXR4KCkgdGVsbHMgdGhlIGtlcm5lbC4gIEV4aXQgMSA9IHpl
cm9zLiAqLwojZGVmaW5lIF9HTlVfU09VUkNFCiNpbmNsdWRlIDxlcnJuby5oPgojaW5jbHVkZSA8
ZmNudGwuaD4KI2luY2x1ZGUgPGxpbnV4L2Z1c2UuaD4KI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2lu
Y2x1ZGUgPHNpZ25hbC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1ZGUgPHN0ZGxpYi5oPgoj
aW5jbHVkZSA8c3RyaW5nLmg+CiNpbmNsdWRlIDxzeXMvbW1hbi5oPgojaW5jbHVkZSA8c3lzL21v
dW50Lmg+CiNpbmNsdWRlIDxzeXMvc3RhdC5oPgojaW5jbHVkZSA8c3lzL3Vpby5oPgojaW5jbHVk
ZSA8dW5pc3RkLmg+CgpzdGF0aWMgaW50IGRldiwgZmQsIHJlYWRlcnMgPSAxOwpzdGF0aWMgY2hh
ciBkYXRhWzQwOTZdLCBwYXRoWzY0XTsKc3RhdGljIHZvbGF0aWxlIGludCBzaXplLCBnZXRhdHRy
cywgaGVsZCwgc3RvcDsKLyogaG9sZDogMSA9IGFuc3dlciBhIFJFQUQgd2l0aCB0aGUgZGF0YSBv
ZiBub3csIGJ1dCBsYXRlcjsgMiA9IGxvb2sgYXQgdGhlIGRhdGEgbGF0ZXIsIHRvbzsgMyA9IGhv
bGQgYmFjayBhIFdSSVRFICovCnN0YXRpYyB2b2xhdGlsZSBpbnQgaG9sZDsKc3RhdGljIHN0cnVj
dCB7IHN0cnVjdCBmdXNlX291dF9oZWFkZXIgaDsgY2hhciBiWzQwOTZdOyB9IGxhdGU7CgpzdGF0
aWMgdm9pZCByZXBseSh1aW50NjRfdCBpZCwgY29uc3Qgdm9pZCAqYiwgc2l6ZV90IG4pCnsKCXN0
cnVjdCBmdXNlX291dF9oZWFkZXIgaCA9IHsgc2l6ZW9mKGgpICsgbiwgMCwgaWQgfTsKCXN0cnVj
dCBpb3ZlYyB2WzJdID0geyB7ICZoLCBzaXplb2YoaCkgfSwgeyAodm9pZCAqKWIsIG4gfSB9OwoJ
aWYgKHdyaXRldihkZXYsIHYsIDIpIDwgMCAmJiBlcnJubyAhPSBFTk9FTlQpIHBlcnJvcigicmVw
bHkiKTsKfQpzdGF0aWMgc3RydWN0IGZ1c2VfYXR0ciBhdHRyKHVpbnQ2NF90IGlubykKewoJc3Ry
dWN0IGZ1c2VfYXR0ciBhID0geyAuaW5vID0gaW5vLCAubmxpbmsgPSAxLCAuc2l6ZSA9IGlubyA9
PSAxID8gMCA6IHNpemUsIC5tb2RlID0gaW5vID09IDEgPyBTX0lGRElSIHwgMDc1NSA6IFNfSUZS
RUcgfCAwNjQ0IH07CglyZXR1cm4gYTsKfQpzdGF0aWMgdm9pZCBmaWxsX2xhdGUodm9pZCkgeyBt
ZW1jcHkobGF0ZS5iLCBkYXRhLCBzaXplKTsgbGF0ZS5oLmxlbiA9IHNpemVvZihsYXRlLmgpICsg
c2l6ZTsgfQoKc3RhdGljIHZvaWQgKnNlcnZlcih2b2lkICp1KQp7CglzdGF0aWMgdW5pb24geyBz
dHJ1Y3QgZnVzZV9pbl9oZWFkZXIgaDsgY2hhciBiWzEgPDwgMjBdOyB9IHI7Cgl3aGlsZSAocmVh
ZChkZXYsICZyLCBzaXplb2YocikpID4gMCkgewoJCXZvaWQgKmFyZyA9ICZyLmggKyAxOwoJCXN3
aXRjaCAoci5oLm9wY29kZSkgewoJCWNhc2UgRlVTRV9JTklUOiB7CgkJCXN0cnVjdCBmdXNlX2lu
aXRfb3V0IG8gPSB7IC5tYWpvciA9IDcsIC5taW5vciA9IDMxLCAubWF4X3dyaXRlID0gNDA5Niwg
Lm1heF9iYWNrZ3JvdW5kID0gOSwgLmNvbmdlc3Rpb25fdGhyZXNob2xkID0gOSB9OwoJCQlyZXBs
eShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsgYnJlYWs7IH0KCQljYXNlIEZVU0VfTE9PS1VQ
OiB7CgkJCXN0cnVjdCBmdXNlX2VudHJ5X291dCBvID0geyAubm9kZWlkID0gMiwgLmVudHJ5X3Zh
bGlkID0gMzYwMCwgLmF0dHJfdmFsaWQgPSAzNjAwLCAuYXR0ciA9IGF0dHIoMikgfTsKCQkJcmVw
bHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX0dFVEFU
VFI6IHsKCQkJc3RydWN0IGZ1c2VfYXR0cl9vdXQgbyA9IHsgLmF0dHJfdmFsaWQgPSAzNjAwLCAu
YXR0ciA9IGF0dHIoci5oLm5vZGVpZCkgfTsKCQkJcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVv
ZihvKSk7IGdldGF0dHJzKys7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX09QRU46IHsgc3RydWN0IGZ1
c2Vfb3Blbl9vdXQgbyA9IHsgMCB9OyByZXBseShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsg
YnJlYWs7IH0KCQljYXNlIEZVU0VfUkVBRDoKCQkJaWYgKGhvbGQgPT0gMSB8fCBob2xkID09IDIp
IHsgbGF0ZS5oLnVuaXF1ZSA9IHIuaC51bmlxdWU7IGlmIChob2xkID09IDEpIGZpbGxfbGF0ZSgp
OyBoZWxkID0gMTsgYnJlYWs7IH0KCQkJcmVwbHkoci5oLnVuaXF1ZSwgZGF0YSwgc2l6ZSk7IGJy
ZWFrOwoJCWNhc2UgRlVTRV9XUklURTogewoJCQlzdHJ1Y3QgZnVzZV93cml0ZV9pbiAqdyA9IGFy
Zzsgc3RydWN0IGZ1c2Vfd3JpdGVfb3V0IG8gPSB7IC5zaXplID0gdy0+c2l6ZSB9OwoJCQlpZiAo
aG9sZCA9PSAzKSB7IG1lbWNweShsYXRlLmIsICZvLCBzaXplb2YobykpOyBsYXRlLmgubGVuID0g
c2l6ZW9mKGxhdGUuaCkgKyBzaXplb2Yobyk7IGxhdGUuaC51bmlxdWUgPSByLmgudW5pcXVlOyBo
ZWxkID0gMTsgYnJlYWs7IH0KCQkJbWVtY3B5KGRhdGEgKyB3LT5vZmZzZXQsIHcgKyAxLCB3LT5z
aXplKTsgcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBG
VVNFX0ZPUkdFVDogY2FzZSBGVVNFX0JBVENIX0ZPUkdFVDogYnJlYWs7CgkJY2FzZSBGVVNFX0ZM
VVNIOiBjYXNlIEZVU0VfUkVMRUFTRTogY2FzZSBGVVNFX0ZTWU5DOiByZXBseShyLmgudW5pcXVl
LCBOVUxMLCAwKTsgYnJlYWs7CgkJZGVmYXVsdDogeyBzdHJ1Y3QgZnVzZV9vdXRfaGVhZGVyIGgg
PSB7IHNpemVvZihoKSwgLUVOT1NZUywgci5oLnVuaXF1ZSB9OyBpZiAod3JpdGUoZGV2LCAmaCwg
c2l6ZW9mKGgpKSA8IDApIHBlcnJvcigicmVwbHkiKTsgfQoJCX0KCX0KCXJldHVybiB1Owp9CnN0
YXRpYyB2b2lkICpsZWFybih2b2lkICp1KQp7CglzdHJ1Y3Qgc3RhdHggczsKCXN0YXR4KEFUX0ZE
Q1dELCBwYXRoLCBBVF9TVEFUWF9GT1JDRV9TWU5DLCBTVEFUWF9CQVNJQ19TVEFUUywgJnMpOyBy
ZXR1cm4gdTsKfQpzdGF0aWMgdm9pZCBncm93KGludCBuKSB7IG1lbXNldChkYXRhLCAnbicsIG4p
OyBfX3N5bmNfc3luY2hyb25pemUoKTsgc2l6ZSA9IG47IH0Kc3RhdGljIHZvaWQgcmVzZXQodm9p
ZCkgeyBzaXplID0gMTAwMDsgbGVhcm4oTlVMTCk7IH0Kc3RhdGljIGludCB6ZXJvcyhjb25zdCBj
aGFyICpiLCBpbnQgbikgeyByZXR1cm4gbiA+IDAgJiYgbWVtY2hyKGIsIDAsIG4pICE9IE5VTEw7
IH0KLyogbGV0IHRoZSBrZXJuZWwgbGVhcm4gdGhlIHNpemUgaW4gYW5vdGhlciB0aHJlYWQsIGFz
IHRoYXQgbWF5IHdhaXQgZm9yIGEgUkVBRCB1bmRlciB3YXkgKi8Kc3RhdGljIHB0aHJlYWRfdCBz
dGFydF9sZWFybmluZyh2b2lkKQp7CglwdGhyZWFkX3QgdDsgaW50IGcgPSBnZXRhdHRyczsKCXB0
aHJlYWRfY3JlYXRlKCZ0LCBOVUxMLCBsZWFybiwgTlVMTCk7Cgl3aGlsZSAoZ2V0YXR0cnMgPT0g
ZykgdXNsZWVwKDUwKTsKCXVzbGVlcCgxMDAwKTsgcmV0dXJuIHQ7Cn0Kc3RhdGljIHZvaWQgKnJl
YWRfb25jZSh2b2lkICp1KSB7IHN0YXRpYyBjaGFyIGJbNDA5Nl07IHJldHVybiAodm9pZCAqKShs
b25nKXplcm9zKGIsIHByZWFkKGZkLCBiLCBzaXplb2YoYiksIDApKTsgfQpzdGF0aWMgdm9pZCAq
cmVhZF9vbih2b2lkICp1KQp7CgljaGFyIGJbNDA5Nl07IGxvbmcgeiA9IDA7IGludCBuOwoJZG8g
eyBuID0gcHJlYWQoZmQsIGIsIHNpemVvZihiKSwgMCk7IHogfD0gemVyb3MoYiwgbik7IH0gd2hp
bGUgKCh1IHx8IG4gPCAzMDAwKSAmJiAhc3RvcCk7CglyZXR1cm4gKHZvaWQgKil6Owp9CnN0YXRp
YyB2b2lkIHJlbGVhc2Uodm9pZCkgeyBob2xkID0gMDsgaWYgKGxhdGUuaC5sZW4gPT0gc2l6ZW9m
KGxhdGUuaCkgKyBzaXplb2Yoc3RydWN0IGZ1c2Vfd3JpdGVfb3V0KSkgZ3JvdygzMDAwKTsgaWYg
KHdyaXRlKGRldiwgJmxhdGUsIGxhdGUuaC5sZW4pIDwgMCkgcGVycm9yKCJsYXRlIHJlcGx5Iik7
IH0Kc3RhdGljIHZvaWQgKnJlbGVhc2VfbGF0ZXIodm9pZCAqdSkgeyB1c2xlZXAoNTAwMCk7IHJl
bGVhc2UoKTsgcmV0dXJuIHU7IH0Kc3RhdGljIHZvaWQgKmFwcGVuZCh2b2lkICp1KSB7IGNoYXIg
YlsyMDAwXTsgbWVtc2V0KGIsICduJywgc2l6ZW9mKGIpKTsgaWYgKHB3cml0ZShmZCwgYiwgc2l6
ZW9mKGIpLCAxMDAwKSAhPSBzaXplb2YoYikpIHBlcnJvcigicHdyaXRlIik7IHJldHVybiB1OyB9
CgpzdGF0aWMgbG9uZyByb3VuZF9vZihpbnQgYykKewoJcHRocmVhZF90IHIsIGEsIGIsIHJzWzk5
XTsgdm9pZCAqeiA9IE5VTEwsICp6MTsgY2hhciBidWZbNDA5Nl07IGNoYXIgKm07IGludCBmOwoJ
cmVzZXQoKTsgaGVsZCA9IDA7Cglzd2l0Y2ggKGMpIHsKCWNhc2UgMToJLyogYSBSRUFEIGlzIHVu
ZGVyIHdheSwgYW5zd2VyZWQgd2l0aCB0aGUgMTAwMCBieXRlcyBvZiBiZWZvcmUgKi8KCQlob2xk
ID0gMTsgcHRocmVhZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb25jZSwgTlVMTCk7IHdoaWxlICgh
aGVsZCkgdXNsZWVwKDUwKTsKCQlncm93KDMwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgcmVs
ZWFzZSgpOyBwdGhyZWFkX2pvaW4ociwgJnopOyBwdGhyZWFkX2pvaW4oYSwgTlVMTCk7IHJldHVy
biAobG9uZyl6OwoJY2FzZSAyOgkvKiB0aGUgcGFnZSBpcyBpbiB0aGUgY2FjaGUgKi8KCQlzdG9w
ID0gMDsgcHJlYWQoZmQsIGJ1ZiwgMSwgMCk7IGZvciAoaW50IGkgPSAwOyBpIDwgcmVhZGVyczsg
aSsrKSBwdGhyZWFkX2NyZWF0ZSgmcnNbaV0sIE5VTEwsIHJlYWRfb24sIE5VTEwpOwoJCXVzbGVl
cCgxMDApOyBncm93KDMwMDApOyBsZWFybihOVUxMKTsgc3RvcCA9IDE7CgkJZm9yIChpbnQgaSA9
IDA7IGkgPCByZWFkZXJzOyBpKyspIHsgcHRocmVhZF9qb2luKHJzW2ldLCAmejEpOyBpZiAoejEp
IHogPSB6MTsgfSByZXR1cm4gKGxvbmcpejsKCWNhc2UgMzoJLyogYSBSRUFEIGlzIHVuZGVyIHdh
eSBhbmQgaXMgYW5zd2VyZWQgd2l0aCBhbGwgMzAwMCBieXRlcywgYnV0IHNvbWVib2R5IGVsc2Ug
bGVhcm5lZCBhIHNpemUgaW4gYmV0d2VlbiAqLwoJCWhvbGQgPSAyOyBzdG9wID0gMDsgcHRocmVh
ZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb24sICh2b2lkICopMSk7IHdoaWxlICghaGVsZCkgdXNs
ZWVwKDUwKTsKCQlncm93KDIwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgZ3JvdygzMDAwKTsg
YiA9IHN0YXJ0X2xlYXJuaW5nKCk7IGZpbGxfbGF0ZSgpOyByZWxlYXNlKCk7CgkJcHRocmVhZF9q
b2luKGEsIE5VTEwpOyBwdGhyZWFkX2pvaW4oYiwgTlVMTCk7IHN0b3AgPSAxOyBwdGhyZWFkX2pv
aW4ociwgJnopOyByZXR1cm4gKGxvbmcpejsKCWNhc2UgNDoJLyogYSBwcm9ncmFtIGhhcyB3cml0
dGVuIHRvIHRoZSBmaXJzdCBieXRlIHRocm91Z2ggYSBtYXBwaW5nOiB3aGF0IGlzIG9uIHRoZSBz
ZXJ2ZXIgYWZ0ZXJ3YXJkcz8gKi8KCQltID0gbW1hcChOVUxMLCAxMDAwLCBQUk9UX1JFQUQgfCBQ
Uk9UX1dSSVRFLCBNQVBfU0hBUkVELCBmZCwgMCk7IG1bMF0gPSAnbSc7CgkJZ3JvdygzMDAwKTsg
bGVhcm4oTlVMTCk7IG1zeW5jKG0sIDEwMDAsIE1TX1NZTkMpOyBtdW5tYXAobSwgMTAwMCk7IHJl
dHVybiB6ZXJvcyhkYXRhLCAzMDAwKTsKCWRlZmF1bHQ6IC8qIG5vIGdyb3d0aCBvbiB0aGUgc2Vy
dmVyOiBhIFdSSVRFIGlzIHVuZGVyIHdheSwgYW5vdGhlciBwcm9ncmFtIG9wZW5zIGFuZCByZWFk
cyB0aGUgZmlsZTsgd2hhdCBkb2VzIGEgcmVhZCBnaXZlIGFmdGVyIHdyaXRlKCkgaGFzIHJldHVy
bmVkPyAqLwoJCXByZWFkKGZkLCBidWYsIDEsIDApOyBob2xkID0gMzsgcHRocmVhZF9jcmVhdGUo
JmEsIE5VTEwsIGFwcGVuZCwgTlVMTCk7IHdoaWxlICghaGVsZCkgdXNsZWVwKDUwKTsKCQlob2xk
ID0gMDsgcHRocmVhZF9jcmVhdGUoJmIsIE5VTEwsIHJlbGVhc2VfbGF0ZXIsIE5VTEwpOyBmID0g
b3BlbihwYXRoLCBPX1JET05MWSk7IHByZWFkKGYsIGJ1Ziwgc2l6ZW9mKGJ1ZiksIDApOwoJCXB0
aHJlYWRfam9pbihiLCBOVUxMKTsgcHRocmVhZF9qb2luKGEsIE5VTEwpOyB6ID0gKHZvaWQgKiko
bG9uZyl6ZXJvcyhidWYsIHByZWFkKGZkLCBidWYsIHNpemVvZihidWYpLCAwKSk7IGNsb3NlKGYp
OyByZXR1cm4gKGxvbmcpejsKCX0KfQppbnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpCnsK
CXN0YXRpYyBjb25zdCBjaGFyICpuYW1lW10gPSB7ICIiLCAiUkVBRCB1bmRlciB3YXksIHNob3J0
IGFuc3dlciIsICJwYWdlIGluIHRoZSBjYWNoZSIsICJSRUFEIHVuZGVyIHdheSwgZnVsbCBhbnN3
ZXIsIHR3byBzaXplcyIsICJtYXBwaW5nLCB6ZXJvcyBvbiB0aGUgc2VydmVyIiwKCQkiV1JJVEUg
dW5kZXIgd2F5LCBvcGVuZWQgYWdhaW4gKG5vIGdyb3d0aCBvbiB0aGUgc2VydmVyKSIgfTsKCWlu
dCBuID0gYXJnYyA+IDEgPyBhdG9pKGFyZ3ZbMV0pIDogMTAwMCwgb25seSA9IGFyZ2MgPiAyID8g
YXRvaShhcmd2WzJdKSA6IDAsIGJhZCA9IDA7CglpZiAoYXJnYyA+IDMpIHJlYWRlcnMgPSBhdG9p
KGFyZ3ZbM10pIDwgOTkgPyBhdG9pKGFyZ3ZbM10pIDogOTk7CgljaGFyIG9bOTldLCBkaXJbXSA9
ICIvdG1wL2dyb3cuWFhYWFhYIjsgcHRocmVhZF90IHQ7CglkZXYgPSBvcGVuKCIvZGV2L2Z1c2Ui
LCBPX1JEV1IpOyBpZiAoZGV2IDwgMCB8fCAhbWtkdGVtcChkaXIpKSB7IHBlcnJvcigiL2Rldi9m
dXNlIik7IHJldHVybiAyOyB9CglzcHJpbnRmKG8sICJmZD0lZCxyb290bW9kZT00MDAwMCx1c2Vy
X2lkPSVkLGdyb3VwX2lkPSVkIiwgZGV2LCBnZXRldWlkKCksIGdldGVnaWQoKSk7CglpZiAobW91
bnQoImdyb3ciLCBkaXIsICJmdXNlIiwgMCwgbykpIHsgcGVycm9yKCJtb3VudCIpOyByZXR1cm4g
MjsgfQoJLyogYSByZXF1ZXN0IHdpdGhvdXQgYW4gYW5zd2VyIGNhbm5vdCBiZSBraWxsZWQ6IHRo
aXMgY2hpbGQgZW5kcyB0aGUgY29ubmVjdGlvbiBhZnRlciA1IG1pbnV0ZXMgKi8KCWludCBkb2cg
PSBmb3JrKCk7IGlmICghZG9nKSB7IGNsb3NlKGRldik7IHNsZWVwKDMwMCk7IHVtb3VudDIoZGly
LCBNTlRfRk9SQ0UpOyBfZXhpdCgwKTsgfQoJcHRocmVhZF9jcmVhdGUoJnQsIE5VTEwsIHNlcnZl
ciwgTlVMTCk7IGdyb3coMTAwMCk7IHNwcmludGYocGF0aCwgIiVzL2YiLCBkaXIpOwoJZmQgPSBv
cGVuKHBhdGgsIE9fUkRXUik7IGlmIChmZCA8IDApIHsgcGVycm9yKHBhdGgpOyByZXR1cm4gMjsg
fQoJZm9yIChpbnQgYyA9IDE7IGMgPD0gNTsgYysrKSBpZiAoIW9ubHkgfHwgYyA9PSBvbmx5KSB7
CgkJbG9uZyB6ID0gMDsgZm9yIChpbnQgaSA9IDA7IGkgPCBuOyBpKyspIHogKz0gcm91bmRfb2Yo
Yyk7CgkJcHJpbnRmKCIlZCAlLTU3cyB6ZXJvcyBpbiAlbGQgb2YgJWRcbiIsIGMsIG5hbWVbY10s
IHosIG4pOyBmZmx1c2goc3Rkb3V0KTsgYmFkIHw9IHogPiAwOwoJfQoJLyogTU5UX0ZPUkNFIGVu
ZHMgdGhlIGNvbm5lY3Rpb246IGVsc2UgZXhpdCgpIHdhaXRzIGZvciBhbiBhbnN3ZXIgdG8gRkxV
U0ggdGhhdCBub2JvZHkgZ2l2ZXMgKi8KCWtpbGwoZG9nLCBTSUdLSUxMKTsgdW1vdW50MihkaXIs
IE1OVF9GT1JDRSk7IHVtb3VudDIoZGlyLCBNTlRfREVUQUNIKTsgcm1kaXIoZGlyKTsgX2V4aXQo
YmFkKTsKfQo=
--0000000000009c04cf0663790fe9--

