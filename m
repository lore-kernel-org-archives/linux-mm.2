Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48728606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF6UlvrU
Received: by kanga.kvack.org (Postfix)
	id 733CD6B05CB; Wed,  2 Dec 2026 13:24:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BDB96B0668; Wed,  2 Dec 2026 13:24:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ACB96B0669; Wed,  2 Dec 2026 13:24:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 35BEE6B05CB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:24:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BC8494014C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:24:27 +0000 (UTC)
X-FDA: 85499868174.16.6984783
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1993F140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LF6UlvrU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235866;
	b=x1acfyUMw2iZZ/XVmfwu+Kq999IkM3Lg1pv2trD8bw2Mlfo65mw9nobqgbupPXgM0zvHFV
	RZQxtPD62VkfNDaumidn5nHWRuj6ldNqh/LMU96NgSJaDeZnRAjsqvWQ5B9UqMscZeo26L
	ErqDb3X1heHkNQDBDvBT+Rd6KJTfFuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235866;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EJiz77WutVk1Se8rO0TdOTULU+UohzOwZqOrYvqi1xc=;
	b=rwyxbKxrzyWGz9WWP9iFjGKnVol/mdiSa6ccXUuqVR2/+MK4iKSZIv8klJyaqhXGcH9Jik
	vNOmQ+F36OeG524+xGsNJsOZmVWKyr95uMDCb0rjQX0C/NswTn7DJD5svv9mJWhieAJ59A
	7kwjGqaoFL2s6G7bomIiRAGMZlq3Ft4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LF6UlvrU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49AC143E30;
	Wed,  2 Dec 2026 18:24:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11B31F00897;
	Wed,  2 Dec 2026 18:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235865;
	bh=EJiz77WutVk1Se8rO0TdOTULU+UohzOwZqOrYvqi1xc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LF6UlvrU2ETq/zwrl5OLxANoXQIzCVFRqnPHhvArTi9CiX9KSK3ugw/ntcT8H+PeK
	 ZYglbAO+P1akKTgTowlP6h5NyR/7yo+M3Yxenaf08cdVtyYlBBKX08l+Vb+M0cKoXM
	 WqJNGayv2iLym6L0yb6Sr+jNZ54MD8vWQxe9SPWo6tM3/Wb4L40VijICKfMtZE/pmV
	 J2XmdGy+LJczcjSmB61JGIiLQJMFYU5hiZS3FiLzNY5ZMZv3KYUnSO5CfV3xOTxYiD
	 +NPh4qOc2igiuEiIb1MK+ktlBzs4qihOJVOC7EfGbT5/X1bxk2OfWplEFRGpLbn0qg
	 ajtc0ma297Ngw==
Date: Wed, 2 Dec 2026 18:24:23 +0000
From: Harry Yoo <harry@kernel.org>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: vbabka@kernel.org, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, akpm@linux-foundation.org, david@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, surenb@google.com, sj@kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v1 1/2] tools/mm: slabinfo: fix inverted numeric sorting
Message-ID: <axBiRKQ1f7KhBsvk@thinkstation>
References: <20261118060317.1802620-1-wangxuewen_ky@163.com>
 <20261118060317.1802620-2-wangxuewen_ky@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118060317.1802620-2-wangxuewen_ky@163.com>
X-Stat-Signature: q7g7pfoy1stooyyi9bbshfdqc5ewfp1i
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1993F140005
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235865-993759
X-HE-Meta: U2FsdGVkX18253Asr3VvE8Ym3S0lr3Rq6UvX0XCIlxafGRVLRqpVFgCGSQ3+ElT3JYY6DEwkc7dK87ODdZajtvctiD6/RxhkCLtsnKH4tJCuHgh9J839a/tozS8/L8oRpNiCBKN7GWxTv8Fz5xKgeD4LcjEr8CIgcO8I3sRRDBAgoirFTU2Til08kkKWINdtPxMkWUvLbmdnGsvvtsAr1Rx7yFO3ejDUYvoN3hfswmU6WdBR09kuuyEZwHY9eBG3Ff+4Zp1TD/MSeZII6ZFphUEYiGnIuCdu5IRQ+pUzPA+TZP0AFxUy3pbQxMx946gsaam5jH7isMJW3FeY7If2h2gRQUjjvq6BL0huPiUiE/fcutQG5qlxHB5GJW6QRzAXfIOnutttNCvpNSd4yg7t/k/bNHCWUhiLxKELFdkpf74huOSPHFEM4UymyterWfzzTqbc9CdFH+XQcsPHGQGfYeFe852zQnVHKY57S/oRfTljB5q7Q8yDzctescKayjogj9WdmZhwo3VGuigJj/t58jjTbQt5lwt3hzfWsU1Re6BX4fVl2oNMxH9d4yr77H5ZJ0BvTsmrWFlXx8rlIKhznntwDhfxtxPhtO0bmT2ojy6cY8fdsx+jAN5yVdINm0woCV3VO+uUZfP5z7PAsGGghIX1cnAWpW7ujvNYndoJSG2MJ5vij/m4fvHOe6UMc+OoP2cIohlUCefec7EgJce+aBFJYecYg2XRc3p/yXhKdxPTBClPC/QzRpzhtc4HHaEYpWlw2dcyFNMXl7qyQYfvFfMPprNR9j+pCDgTB4crVLt4yePmwQ98e2uP4MKfs+ite9QM3dfOz9qFH5A+bkp2TRjaWW5+DRYWV+/G6GNZfp59KBSXybfsO1VsbvRxq6L3+n9GJM3/KFP4tmS6J9A8W+kOCFRaD8UDa+cORLPuszLiDBlJ2A3KUKju4hBui51v9gkdy4Tm3RQXWx0UnAx
 o6g5Yt0G
 t89HZ1c9f4VDbkRHrKB0q1vNsDapmlaz7jdtxAtJdn0gRaUxg5JSGDHQ8L28H+mzTb6FMiio2wQ133ajgAUN/5cyygLE9xRZf3s8PWA2EWYcCLkmk18NO+TdpqwaM8kHK4OWvws6iwrxxBhxxjd5neWasZSO0A+B5rdQ4c2+3mKFb4qwoHRGMUuxW4ElBWYyCchy7XzVBU6ejm/PZPTu37AfP5atfFjK/Bu1vitRqrG2x4wFIOmrAgDwzW7U8b6n+RaH1XWMYHrL2xRwaSDHZ19EgsA8Bd7FmfsdiiBWcPL1v6ny18W+PJEyPMRvRRoamtDyiolKSukXnAcRyS5AZXD0AcfiPpVN9zxa2Ihb+yz1mJlsQSfQAsjXzqNpKKHnh53voTGvXPiAiBQF9TtFg8yJ4mpSUTFQq20emMuIFnRSnc6iphLyjiHyla+loB60TvvCEDAHFvRWFzH2j9dqpQCGZpPYU7+nRrFgXjmlq4wI0gQ4L5vxaeJpWKnakhO43WmJkRuPoVcPAGKaaTKSWAwR+Ug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 02:03:16PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> The numeric branches of sort_slabs() return either zero or one for
> unequal keys. Negating these values for -i never yields a positive
> result, so the sort does not swap entries with different numeric keys.
> For example, partial-slab counts 30, 10, 20 remain in that order
> with -P -i instead of being sorted as 10, 20, 30.
> 
> Return a positive or negative result for unequal numeric keys so that
> the existing inversion works for size, activity, loss and partial-slab
> sorting. Preserve the alphabetic tie break for equal keys and avoid
> subtracting unsigned counters.
> 
> Fixes: c09d87517298 ("slub: add slabinfo tool")
> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

