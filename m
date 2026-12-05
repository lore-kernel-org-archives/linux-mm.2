Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86467606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 00:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOgC9yDX
Received: by kanga.kvack.org (Postfix)
	id 902DA6B00EF; Fri,  4 Dec 2026 19:46:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B45A6B05B1; Fri,  4 Dec 2026 19:46:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A3146B05B2; Fri,  4 Dec 2026 19:46:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17B526B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:46:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 86F9F403B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:46:12 +0000 (UTC)
X-FDA: 85508087784.09.05BFD40
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id CF419C000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:46:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YOgC9yDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796431571;
	b=zYFFkpCbk4VmtA6kLLyd0A1qD1+1AlRlfHk5/cLPUzUPN+ZUCFB+L0XMC2138MsURZ91Lc
	0y1rTQe7qGWWjd4Ldz1kPhH+oIhnAj2+uT1ecNr+aWQBNCTiTLDBw0SKMfH/cQc9Dk/AJQ
	VpSiGz6Ty00q23zlHcRjhb+o9UuIGfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796431571;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gtWV7KtL3plcokzTTMo8olmEUPU3vMbWUNbv1CM6T2Y=;
	b=cHIbLjR25udCaNU7ozvju9VJH+3sOc6UM5d2eRbUVqvSCKA/PUFXWlseDM0YV5gV70rVMi
	mkhQuD650exOynfzUXFq4Gz0KSTe20rPLRNgwqIbPE5xB/hCVssfkkOfICT2UwvdA5QcHl
	8gFWQJseD3uAl2jjyJLfJuhtZVrAOZc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YOgC9yDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3836E61E57;
	Sat,  5 Dec 2026 00:46:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9CF1F00936;
	Sat,  5 Dec 2026 00:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431569;
	bh=gtWV7KtL3plcokzTTMo8olmEUPU3vMbWUNbv1CM6T2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YOgC9yDXgkuiTmd7a9lyyvn2EhkYYgkIPtkZquCCzO7Z71slXRPqMQIG3uHbcPBS7
	 3nLX9eeOV84vFGDsPtjQ3o3maGbm7bN+vD8VALsYV9xiAc3A//+vrRzGWptbG9wsmV
	 2NlCjJL/FjgTlP9c1jAwHqk/82/JqQHUK7GOPQ9oCKknHuGDJqoSBm/BeorsADNiwd
	 25gSp4O4GGxlwsF0rTi/ODG5cnSeTPz7YTYwpVXIUismxiTPh66evanw/Ly+RZq/o5
	 DVCVpgypnN/f5d5uCyK2l47jw9/M5WlSxzLZqjdM5cynQ1k7hnAMHn+scDrTNGf9Er
	 H7I7yh3bMUkfQ==
From: SJ Park <sj@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	linux-mm@kvack.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Date: Fri,  4 Dec 2026 16:46:01 -0800
Message-ID: <20261205004602.95055-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204153215.3310837-1-usama.arif@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pzeopp7fi9khu9jgocxrpoi1n8fzfdgn
X-Rspamd-Queue-Id: CF419C000D
X-HE-Tag: 1796431570-776572
X-HE-Meta: U2FsdGVkX19v7KBgd7EIZWD2QSeWqB/AQhFfTrPdY1kt5nVcXms6DiqGYcgRJlFVMgJdxrm7Qt++UvBXIGUR4MRvvGqU3XNGhMv4DqwejPwvoYyQ4r7QYgWfta79MSPr7u8J0iqx3SnSj7yxVfE3M4shn1qckN46wYNbDk/ebAmj+1lz2nvcfcty9oc5FglOdp9h5Y5S4DeprAA5Ue41C8ttCiWPjvR0a+GPouZ/pDqt3OGCkjF0lA0uIrc2uJAncv9sOIwfpUW9QGn9nzedaEcdTL47cS/Z5lpIp5vpQ/5yUR+OCtkL6pcvJxB3JaDilIsfI7r2LdUFSEfU/Ju2sl+aNdrwX+1L3vzJdwQWh2FmXfXozsyuNOWaRjludLT4H4/R/DTuh0rLAQnVUJeKYl25oRHAIaehUdRDYSiBgt73ZGK6+1HI2Mzwcec/iX6QhJRv6Oz9Od8scNOALg+yWsxBCKNzJ+nFGoMx3aAjJfVQylm/0oA3zyhdavawIUySAH35odLZl0DcbNKhSQQvbHYteNEeeSKXK9plGJboEU0zSb/CxWQckKuRM19M0bF0Uv3Hzmg5eZPfh5VWPTNhLgat2UQi5PhRUrXgEGFn8pbNqPV3HKO352ENSzzdeozRBek8O6N5Sg5Bt4sW99/MX4bksPRGpx5cKXCFFHCGG+iRdkUnz1v6v76DrNBsyKysFGNzGH7/iN+w7kecwYq3bEcvYQzdOWS01cZvPgT5BKI0231Yi8+DiYwKCnvqTd834ylhkl4BJD8qy+ktNtXlxcWCCcNf5ItqH60xyFbQM08iWujU3ZgQmekrw9bKNkcAfh5UN2TXoXRuDet9SIqQeEXg1QieBBF+UqrR2NgWv+QuJ15SP+oWBnLiE6JOSg1wH+5UoZi8el86YGqw/4EnuS4/flkUPcDGbMAkY2rdV6Y2q+JYekES9Y8GeX93eVGKC1WmKwh9u2rem4EnB8s
 AUuNZM8/
 OmauMH5vNsPtVf8wMXYQraMPL+P2AssErpGCGf/Kc0zH36dMJQ8BXOX5OPWY3usdM/3NCALBAGPtKO83Rpxgyhswj0Gcn0FkVsCv/2qX7vkG/VN9aLKeXFt2bSNrhxlWeEWfsJ0LMkdvIZDM9/lJsfObcU7cmQOC5a0dOanVlFA+H/CevpU3VrUTmyJBafy14hkmXjNAydZO16rdrDfl5dTkHq+uT1HuzPuKMab4as7exhIptPaXytN6M0AUkCrLOtKQTSCoSXqHSdnf1NIBvALlN9o6SpDgHTM52mzgmlm7olBTgWIg5Mdjpr8q8Ht8uwpcJujU0Ub6yXK/ZVsR0cv2UOt7+YU77LOkZyLsripKv7P6hjkGlX+uET/iWYIFvVO0/89XpbunHv0DQMVyDX964Hn4xAaChm3Jixnfosp5ven8cK/B2bUIoNKNZ+QP5ZxeWq8u21P14zNI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 07:32:14 -0800 Usama Arif <usama.arif@linux.dev> wrote:

> On Fri, 4 Dec 2026 15:14:02 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
[...]
> Also this is a slightly broader topic. I always used to send non fixes
> on top of mm-new. Should I still do this?
> 
> I see mm-new, but then I also see feature branches in [2] (or is that
> just sub system fixes?). [2] also doesnt have a zswap tree.

I'm thinking T: for the source files on MAINTAINERS file as the fundamental
guideline.  For this case, the T: for mm/shmem.c in MAINTAINERS file is
git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next.

Obviously there could be corner cases and complex dependencies that make a
single rule can't fit all, though.


Thanks,
SJ

[...]

