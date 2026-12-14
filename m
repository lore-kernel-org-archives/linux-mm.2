Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1B65606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8egGy9x
Received: by kanga.kvack.org (Postfix)
	id 198886B05B6; Mon, 14 Dec 2026 02:38:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1495E6B05B7; Mon, 14 Dec 2026 02:38:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05E5F6B05B8; Mon, 14 Dec 2026 02:38:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC47C6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:38:27 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 49A7C402D2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:38:27 +0000 (UTC)
X-FDA: 85541785854.29.92217F6
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf02.hostedemail.com (Postfix) with ESMTP id BDBE880011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:38:24 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=x8egGy9x;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf02.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797233905;
	b=pHchkiMrqJAiUSs3YVvudSOuDhWAb9GdC/fCijv3i/a5vsbrYO3/FwIp/AGpJBFlg7XPPi
	phg1iJV4C3S/hjQy4jQCDYIR3QlkPJqDpJV8TLOBU3iiOSdLoZ4Btx5UyR+Ixwga2gbzyL
	+rklBcJgJH0sQEAeeBw+h/r+ZJKHkMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797233905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r8FzoYSnIOGjqKEz9LnXco3AxK8+/8tFsfyHiz24eNs=;
	b=r+zjZz1XkE9JxDcRRrXot2PVMBqSuF5IKtXSEKgkMbXTYxgf1Ge3MfaVCtfTG1tzwmuKTT
	g/qJgwEu9iMIL/u9VBZOf4vd+caKPYoPj3AlAGgce4nTa30l/oqjFQ2dZImRKhwyKy9nkQ
	RvIBp/KVNuzSHzxoxRS26rbG45EA7GI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=x8egGy9x;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf02.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=r8FzoYSnIOGjqKEz9LnXco3AxK8+/8tFsfyHiz24eNs=; b=x8egGy9x98p6+Q8FZdXenrsBYU
	3CA46oLEkyJBSB/NH+Ua6bNxWFthH3pbrbotCjz99AkuySVKujpijx0pju3nLgFY1hB9hY8yxMKzT
	uOUSF9L+KVfrD2AkbnGitKTuZFA7ZMZrTZYXm1WPixNRTCauEU/grUvaYcAONyOzp7MN1MmKqsVEp
	k3ER5gJ7u1ywfEqoa7g4mEx2ItJ/jgtu6D2zmByR2ASHPyCYBuMd9Jy7Ja9nxiPT1MOJdZy9vJ3/J
	FcvhODaAHN83YEbrnFngNKd3seDeYE7cQOWRC1Cz5C1qakv4CDpvG1Jfn6YhevL95E/oQ3zSfLEgT
	wpe7uHvQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0dR-00000006WcL-2fNV;
	Mon, 14 Dec 2026 07:38:13 +0000
Date: Sun, 13 Dec 2026 23:38:13 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	gfs2@lists.linux.dev, ntfs3@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev
Subject: Re: [PATCH RFC v4 1/3] iomap: add iomap_zero_range_killable()
Message-ID: <ax-c5cVS47CHB1_8@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Stat-Signature: ej6yt1iz7hup8jfbxzyg9wo3gci1rm4z
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BDBE880011
X-Rspamd-Server: rspam07
X-HE-Tag: 1797233904-975817
X-HE-Meta: U2FsdGVkX1+gW1VtzP/NvMs8ylDMFL3Ej01fYwUNvKw6kbEPPoYef+GdAX7xTIniKFC4CpZgJGdz8Ii9eHQNedbhSuk2LNcYAu3a3fxc7u2QidBo/hWQUjNIv2bKgISJ9GD4QV7urGe1Ffu65eKREK5yz5R8z5efm4uDV7dgwe20Hc1hlKC13P0afRPFRw4jpPVSeS8dY7LoFr+F2jtYh25LPcXD8K4y+8IPJQ2OCevRiqVoyMwafTRfW5GJu69q4HWIVa41PVAQISAprmdWiTjTgKSawfM7Xhw3Vs4A31fsnmS/vLN5ibmFd6a1rGnHD5uo7TRU3RLxEd1mfjep5pvdvU4QDw0CY2IAjO8/QBa+vznk72+uNJ3nyUg4pTE1zEYPKGghXOVtmN76nIPMBUSE5zC1rjtQI3KVpj+y6+UcBFkNK7t0yHIGR6mPzkaYuv+HdYTcffe36AL4D6ZCWrOwSvayGveKQWtrNy31k9Dfk900bKtK865NGOAtRumERLOgswuw1fpEivowYICst4PdTZmlkrZagKMEeLjSdZeCnrW74+w6YD6ec9Jh0awy191dDHzTUsZxY1PU2/RETbJKKC8h97lYyZM97uXFlHkq+1SaBpiQ2UM8MI/IpcB3yTI6DSY+wR+Ko3DyjYCeIM2dxgU+vhfBHZEm4Q5lNEJUGgHBntkPcYqncdbMpplZVI31pYw4uJ7wUFR9bssBSrlUG11vI6+OEvWEZ/lakXE4uabMJBNBYIs5kZyMkZ1pmVRVw4UExFDH7mf+F3uOQW62XWE2LWgIEVnv/lzNPfYoyd7WVG1rI1lyZIV+CMvep1Z6cQw6+8yLAPQHkLkr8VutZ7Vbn+rO6AOKAfgtEzeFg/AOtWUXlOKMSxCggpvRE2fxeGeHLoIqT3qb7FWzxk/jZfi5TvxASRtCukn/fElwzdWrtfKSrGeuzLJ1w2TrJaemMlU8LTGDH8Ogyni
 4SdAgkNi
 z6RHk3aNtDnS2S7ID+HCvUIB4Ls3xq0KxsvrqEo5P9XnQk6FBkfd5Vmjg1zQhC5prbHRrIot99gbFD4CDgjxGO51XF5AwgKMBTwi4YHPInGXVA5RJZxU3/Rs+F9elmYQoUOVDGL1nBtpQoAUwJrp1XgKGAKUO8/LtvsYLWEpAJB+eSC2+OQi7yHq6To0hg+zyzIfk9KjkBnDDvUIpEOhIyPwO5ZG3lkwuHmMnXF+3+zheW0FQt8dyuzTFuUjpMEPAGs9o1WIhxqv7GkkKS0WLBwCvWWMmP7vhDYG50HVUpZTIDdHGfIzzB0YzBzMKiPqfKBot+7bfLyYdDLbxumkYf/RA+m2h320Xi5sRvA1BahfAoJ8n8kpe7vT544aYr/JrlB1AkymzVBrmI0PIhpiFLqsa+X65I2o5EWiLa8pkePQAaYmJDNw1Rqlm5pfy5ys0EDWJ21wmxpiC8T8IubtuJXjxPVH7cy4xQGHCL22wrnVvGZJTJ/3RgsNZdc2SizThFbNVLXsRhrNiEcElec5lGTtWYXwJrRT0mZCesUVK4rsoo7TUBqQ76r6Y2Gv0A7ngukyYpQgc5wJDSmbuQwCtmAak+v2veKkRPf1PqXxf2Cjr1ASXlvnFB+WEbZr5RoeSiw0lOMqbSCGm3iaet2GttdpM02XIb7FqV5Gm3qr78EQYx4VtVn71GTeKkxQ1OJ/lV+1Os42bbrB4wqR/pvmmi7qVk2phAf9z4c8LrhwyoJyNaUsfrlQY983IfPEf/XNloDcirybwMoALHpfnU1WudTvOES5NWynJ6gc/5PeMfonwBIOrtZV4Tqg4QWqid4mSeU+d
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 08:58:03AM -0500, Christopher Lusk via B4 Relay wrote:
> -int
> -iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
> -		iomap_iter_next_fn next,
> -		const struct iomap_write_ops *write_ops, void *private)
> +static int
> +__iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
> +		iomap_iter_next_fn next, const struct iomap_write_ops *write_ops,
> +		void *private, unsigned int flags)

Please just make this the new signture of __iomap_zero_range instead
of adding wrappers.  And resplit the patches a bit - the initial
patch just adds the flags argument, and then later we make the killing
opt-in.  Also please add a WARN_ON_ONCE that checks for the allowed
flags: initially none, then later the killable one.


