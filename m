Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB40F606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZiBPLJ5w
Received: by kanga.kvack.org (Postfix)
	id 7A1F56B05B0; Mon,  7 Dec 2026 05:20:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 752476B05B9; Mon,  7 Dec 2026 05:20:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 668B86B05BA; Mon,  7 Dec 2026 05:20:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 27C3B6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:20:46 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 807DD1C43A9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:20:46 +0000 (UTC)
X-FDA: 85516793292.18.6978ACF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf30.hostedemail.com (Postfix) with ESMTP id D810380002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:20:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ZiBPLJ5w;
	spf=pass (imf30.hostedemail.com: domain of lkp@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796638844;
	b=QmKaqKuiDw7QNSqevdm8S5Yvgli+3MvUcGC2lrWupaGtFijGGGqbKmYt143cRgEwoph3OG
	LcbwaPai52sYbH4bohyt0HSZYRHJkYAx4SrjTDT06vHtrYWOpHRkxQq74Dsje+Yk6e6OBq
	2mu6IsluXhYOWIIrWYIVotFXvYqof8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=07O0lmSTWk68PPKbb9FBzRmiuEP4Cd6Yvw78yUR2OTs=;
	b=IJ7tP2NnRAcajmdGpxOs8k+UBmvHTUoP2QdkBwTUfRT3uVATZmVHu+noSq2/mEmZU+OnbC
	5ZUPLWUhAAsePaVJySp4t7SELAIT8+bLDaNHPSIFz8VO3mUNtHCWYY4rFJxhFjN6XqI5g9
	AdOGgKwJ4NoP0bc+4djfrUMq5PRhbwg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ZiBPLJ5w;
	spf=pass (imf30.hostedemail.com: domain of lkp@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=lkp@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638844; x=1828174844;
  h=date:from:to:cc:subject:message-id;
  bh=07O0lmSTWk68PPKbb9FBzRmiuEP4Cd6Yvw78yUR2OTs=;
  b=ZiBPLJ5wqUtLM5sR5uteRKGIVgAEbBg0OAApUPRWAWkSUPB4vBYHAmfk
   V0uCKr8p9yL5qy9Ie2pBBEI466+a74vN++8TYB3Lg3dtzjfGt4ZZjxIuR
   h1tXh4C69JYUsyTCiSBh1QF6v73GZgsyreoFrEBUuDf5yR35tCo1Vmz6a
   rD60KeC/dFBD6dSrQyRbIjR9Lie5tRbBvK9bQa9M6PLi99YhYC7zxiiYK
   Jj+6YmqAPncQrX3z/tiaIzRJaOPNLG4oJiMKK1A9efyqHwM+pr5KwsuBv
   99+/xOu9o/8zRNINAzH37MdASrX/0zeZurGQwedo1qm3bDueEi8BMgrFx
   w==;
X-CSE-ConnectionGUID: JpiugBHESp2Y9uu2qCxnUQ==
X-CSE-MsgGUID: 1NFfRCQERSC6ze2GI7J/bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5557705"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5557705"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:20:43 -0800
X-CSE-ConnectionGUID: PiLnNZJCSpG+OrIHBPL3wg==
X-CSE-MsgGUID: BlRsj/MoSzaV0FF2NmSc3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14705266"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 02:20:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaVpm-000000005UE-259y;
	Mon, 07 Dec 2026 10:20:38 +0000
Date: Mon, 07 Dec 2026 11:19:45 +0100
From: kernel test robot <lkp@intel.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-nonmm-unstable 99/237]
 fs/ocfs2/inode.c:2076:8-15: WARNING opportunity for kmemdup
Message-ID: <20261207111358.DjlJKfBq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D810380002
X-Rspam-User:
X-Stat-Signature: nf7foih5mhesxo93zfer9xmasdmksnqd
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796638843-969053
X-HE-Meta: U2FsdGVkX1804gtyjM9pgRKbBiy9Rd0Bc8Re2ooQmiSe0rQJjhZ7OpalIT+emWmDFeY26v4UMDYI7VKWNbEpN9kGVH1BK3GbiqHdyLrMD0p9Sj30ll4urj31m+YiFwgXCaHi6tF+WJ/tTbc124ThnujraNn4Qdv99s2jFuusfKogycWbNNScljBa099crga1d8vTaiOyC+8pCPB22NXjx+v5cwIhFpl5b+3UJGtEobyS5dBUvTckLlWzu0rjs2qytbqkT4nVv+VUz1m21pWORcZjSJMRnsVORLUZ4v+xb6IIL9uK1gNRsSrL2RfY7673pttOeo+neQOFFQk6JuksaEHV8ItPF+wk/YMdWhOy9MK/Im3gtIOcHuy4MdkZC03erTs/Bm8BAUvLYIt3yfXYdW36wr13FS9WNbjkbIiRBY4eupSNkd2eeTUq9ueBns+mIB/vf3ai/ojOuoC12iX5NVnazx4yMKJ1P3X/dRc1v9bK598flIngKKvECOXZX36SJxRIwYyuM4RDojViKxS2FLhLRl80q/98k3N3jHCCtKFsaVavMmH9XyPElD21txd76S7M+ZaGiIxoCUBK+2XPmLIDgw1BXidS3k0XBQrTpWNuuYOrZr91+lPsWfTMP5nERZdim6KJwRkFdRiZC+OCnNdqEVcU6BTm7cNSvMTXGL51I5kbDjWNj0pL+/A0neqJw0uIA2+a7c7gFzDQ3ZdjDtDOCEFnO80qNdGwxqPXfV8IKyUTfN8pyKpHbSfrAF4Z+6fdDaPsNlgyWKGAWtwvahJlmaZ+wnDVFyR4r4H0D9e/VQaEAKXs3QjPWXG4frDUt8+ndMJmH03U5eV8jg+ITUQtqosPqaW7GWCok27lA1lhzWabZ+8EG2VMOBBkx3FLhO0sgKrsRKc3jbTNsb6eaoWz3pF+8jM3N30fLMVupDY859HBttpiZSVRs0ODNCIY8HVqclGDedw7pKqirfh
 8uNWKfgH
 LTiMawNqo0uu8ktfHgb5F3CqkIqVv1bGr+9KWU7R6Y8rSjD61dJkiZHUibhMyGnK1mcKB4UVw8yXX58nHPTGpXLwXfJ6dGpha0OuE+Glvog/nvZTQC0h85BKfF1USrpfMULqVE3gSXd2fKRB4sC8k/QKAeslEUkIT8Abzmcesxt/Q1ZPvSWp6ICXYLjMHeI8Jug3kZ9A92HfwsPbILtE3xS7BXmF0wRyyCUiuFCLo2NymVI15rEialyg6gbXqg1SSzLqwt2cR0fPecVmbV88s8OVSyVmHU+O+HCQmsH8rjQkfqwW1Jj0b/pR2GFDNePpj1ZORzg2RcTw9YDc6MiPYJwggTPGM1fgm/Q/LNY0ULiS/89dTZ1tKkne6mcnMN3hVBuIs8jC3LfTVWlYEs/pcduKHA1hsC6xnsTX7LT9Q8YwWQxg1WEE0kKqE5Rcr9QyT0l9CE6iLhhGPvRAu7POCjGFmL19wCVgoq07fq9waQsWWSwl59yc/scCxjq9NLuB/qi5y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   e2674c9d19cedf62a4ebe2c6eab52b604787b5b3
commit: 6a1a4080bd91af96875c8fce548de653bd7b9fe1 [99/237] ocfs2: report unrepairable corruption from online filecheck fix
config: microblaze-randconfig-r2100-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207111358.DjlJKfBq-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 12.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ocfs2/inode.c:2076:8-15: WARNING opportunity for kmemdup

vim +2076 fs/ocfs2/inode.c

  2059	
  2060	static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
  2061						      struct buffer_head *bh)
  2062	{
  2063		int changed = 0;
  2064		struct ocfs2_dinode *di = (struct ocfs2_dinode *)bh->b_data;
  2065		void *orig;
  2066		int rc;
  2067	
  2068		/*
  2069		 * Snapshot the whole block before validating it, and keep the snapshot
  2070		 * until the repair is known to be good.  ocfs2_validate_meta_ecc()
  2071		 * mutates the block in place while attempting a hamming fix and leaves
  2072		 * the flipped bit behind when the crc32 still fails, so a snapshot
  2073		 * taken afterwards would record that stray flip rather than what was
  2074		 * read from disk.  A field by field undo would not restore it either.
  2075		 */
> 2076		orig = kmalloc(sb->s_blocksize, GFP_NOFS);
  2077		if (!orig)
  2078			return -OCFS2_FILECHECK_ERR_FAILED;
  2079		memcpy(orig, bh->b_data, sb->s_blocksize);
  2080	
  2081		rc = ocfs2_filecheck_validate_inode_block(sb, bh);
  2082		if (!rc)
  2083			goto out_free;
  2084	
  2085		trace_ocfs2_filecheck_repair_inode_block(
  2086			(unsigned long long)bh->b_blocknr);
  2087	
  2088		if (unlikely(ocfs2_emergency_state(OCFS2_SB(sb)))) {
  2089			mlog(ML_ERROR,
  2090			     "Filecheck: cannot repair dinode #%llu "
  2091			     "on readonly filesystem\n",
  2092			     (unsigned long long)bh->b_blocknr);
  2093			rc = -OCFS2_FILECHECK_ERR_READONLY;
  2094			goto out_restore;
  2095		}
  2096	
  2097		if (buffer_jbd(bh)) {
  2098			mlog(ML_ERROR,
  2099			     "Filecheck: cannot repair dinode #%llu, "
  2100			     "its buffer is in jbd\n",
  2101			     (unsigned long long)bh->b_blocknr);
  2102			rc = -OCFS2_FILECHECK_ERR_INJBD;
  2103			goto out_restore;
  2104		}
  2105	
  2106		if (!OCFS2_IS_VALID_DINODE(di)) {
  2107			/* Cannot fix invalid inode block */
  2108			rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
  2109			goto out_restore;
  2110		}
  2111	
  2112		if (ocfs2_dinode_has_no_valid_flag(di)) {
  2113			/* Cannot just add VALID_FL flag back as a fix,
  2114			 * need more things to check here.
  2115			 */
  2116			rc = -OCFS2_FILECHECK_ERR_VALIDFLAG;
  2117			goto out_restore;
  2118		}
  2119	
  2120		/*
  2121		 * A failed ecc check means the hamming fixup did not produce a crc32
  2122		 * valid block, so the bit it flipped is bogus.  Undo that before
  2123		 * repairing fields, otherwise the ecc recompute below would stamp the
  2124		 * stray flip with a valid checksum and write it out.  An ecc check that
  2125		 * passed leaves good data behind, a successful single bit fixup
  2126		 * included, and must be kept.
  2127		 */
  2128		if (rc == -OCFS2_FILECHECK_ERR_BLOCKECC)
  2129			memcpy(bh->b_data, orig, sb->s_blocksize);
  2130	
  2131		if (ocfs2_dinode_has_wrong_blkno(di, bh->b_blocknr)) {
  2132			di->i_blkno = cpu_to_le64(bh->b_blocknr);
  2133			changed = 1;
  2134			mlog(ML_ERROR,
  2135			     "Filecheck: reset dinode #%llu: i_blkno to %llu\n",
  2136			     (unsigned long long)bh->b_blocknr,
  2137			     (unsigned long long)le64_to_cpu(di->i_blkno));
  2138		}
  2139	
  2140		if (ocfs2_dinode_has_wrong_fs_generation(sb, di)) {
  2141			di->i_fs_generation = cpu_to_le32(OCFS2_SB(sb)->fs_generation);
  2142			changed = 1;
  2143			mlog(ML_ERROR,
  2144			     "Filecheck: reset dinode #%llu: fs_generation to %u\n",
  2145			     (unsigned long long)bh->b_blocknr,
  2146			     le32_to_cpu(di->i_fs_generation));
  2147		}
  2148	
  2149		/*
  2150		 * Only copy l_count into l_next_free_rec when l_count itself is
  2151		 * sane, otherwise the repair would spread the corruption to a
  2152		 * second field and stamp it with a freshly computed ecc.
  2153		 */
  2154		if (ocfs2_dinode_has_extents(di) &&
  2155		    !ocfs2_dinode_has_zero_extent_count(di) &&
  2156		    !ocfs2_dinode_has_oversized_extent_count(sb, di) &&
  2157		    ocfs2_dinode_has_bad_extent_next_free(di)) {
  2158			di->id2.i_list.l_next_free_rec = di->id2.i_list.l_count;
  2159			changed = 1;
  2160			mlog(ML_ERROR,
  2161			     "Filecheck: reset dinode #%llu: l_next_free_rec to %u\n",
  2162			     (unsigned long long)bh->b_blocknr,
  2163			     le16_to_cpu(di->id2.i_list.l_next_free_rec));
  2164		}
  2165	
  2166		/*
  2167		 * Recompute the ecc before revalidating, but do not mark the buffer
  2168		 * dirty yet.  The initial validation already told us whether the ecc
  2169		 * was bad, and any field repair above invalidates it anyway.
  2170		 */
  2171		if (changed || rc == -OCFS2_FILECHECK_ERR_BLOCKECC) {
  2172			ocfs2_compute_meta_ecc(sb, bh->b_data, &di->i_check);
  2173			mlog(ML_ERROR,
  2174			     "Filecheck: reset dinode #%llu: compute meta ecc\n",
  2175			     (unsigned long long)bh->b_blocknr);
  2176		}
  2177	
  2178		/*
  2179		 * Only i_blkno, fs_generation and l_next_free_rec are repairable, so
  2180		 * report whatever is still wrong instead of claiming success.
  2181		 *
  2182		 * Validate before dirtying.  ocfs2_read_blocks() clears BH_Uptodate
  2183		 * when the validate callback fails, and a dirty non-uptodate buffer
  2184		 * left in the block device cache makes every later
  2185		 * OCFS2_BH_IGNORE_CACHE read of this block skip the disk read and
  2186		 * fail with -EIO.  ocfs2_read_locked_inode() also bails out before
  2187		 * upgrading to an exclusive cluster lock and writing the block, so
  2188		 * the repair would be flushed later without that lock.  Roll back
  2189		 * instead, leaving the buffer clean.
  2190		 */
  2191		rc = ocfs2_filecheck_validate_inode_block(sb, bh);
  2192		if (rc)
  2193			goto out_restore;
  2194	
  2195		mark_buffer_dirty(bh);
  2196		goto out_free;
  2197	
  2198	out_restore:
  2199		/* Leave the buffer exactly as it was read from disk. */
  2200		memcpy(bh->b_data, orig, sb->s_blocksize);
  2201	out_free:
  2202		kfree(orig);
  2203		return rc;
  2204	}
  2205	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

