Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C054606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC+c12X8
Received: by kanga.kvack.org (Postfix)
	id 1C9736B05B1; Fri,  4 Dec 2026 09:47:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A17E6B05B2; Fri,  4 Dec 2026 09:47:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DF896B05B3; Fri,  4 Dec 2026 09:47:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E2F206B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:47:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 71842160435
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:20 +0000 (UTC)
X-FDA: 85506578640.15.24281D7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id BD905100007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:47:18 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nC+c12X8;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395638;
	b=ErL/5r/SOwEHljS5SVy3HrBT0msh/fTz8pQ8Kryv3u9sCm1TMJ3LqBKR5AqxLp6rqNLNIL
	t+WRm/SG9p3veTi6xRiT7nXOwEbMykacG+WBTsN+/o3vWcX5VJ2KpsUWRfM8au8RWT5Evx
	EvDHTHUmd1Qad8Mrd9bvKLf7cwnlELo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2LVXXzp1vnh+jOqcKGQdRDxTH/vEGlWzMPePuWo/s2M=;
	b=n/jXKDvS892eQ+1/l6LE9Yoh0kvcIqWs4XjI954OWG40iiTW+RPTOoijp3C2N6a9iMxNTp
	7yaZCWYCqWNfAB1nXSUMcugD7OdZTpy1CqKYcdIdTOd5inaWNnbavVs4Nrs+6YGfDkx2IL
	Yi81RvAR2iHfsElJMzf5vng51m/zcS0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nC+c12X8;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E00D262093;
	Fri,  4 Dec 2026 14:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F72C1F00897;
	Fri,  4 Dec 2026 14:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395637;
	bh=2LVXXzp1vnh+jOqcKGQdRDxTH/vEGlWzMPePuWo/s2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nC+c12X8Iz3FqcfLTDnj7DW/X1CQcjawhJW+1xGGea0XGdR4JwC0kVCLr6CM3bp6s
	 RJNUpp2z5UYwUQj2iNVVbMKcg5BgTNiUeljDVW7+gH/FcUj3BncxiOj+aETRefK/V6
	 Gsh8G4g3yAuUqJA7GshoEj8C1/ugExecQouAcJF06DYwDpMKUm9e19a0GzwIihhoe5
	 KfI1BQ9DsnSbNu75iS9OeEn7SCEwuAQ19y9EOM4xixwlqMi9nHqqMgwiiWB8rbTO5x
	 Koq+tQdFNykuAEWcvycQGHrQe//Jo1J2v31wZ6DAxJdd3YA5kZa1CgvoqhNdbaCOuv
	 pB7ZQkw0TSe0g==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: vbabka@kernel.org,
	hao.li@linux.dev,
	cl@gentwo.org,
	rientjes@google.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	surenb@google.com,
	sj@kernel.org,
	Xuewen Wang <wangxuewen_ky@163.com>
Cc: kernel-team@meta.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v1 0/2] tools/mm: slabinfo: fix inverted sorting and totals
Date: Fri,  4 Dec 2026 14:47:09 +0000
Message-ID: <179639559080.3525395.784168776302370004.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261118060317.1802620-1-wangxuewen_ky@163.com>
References: <20261118060317.1802620-1-wangxuewen_ky@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BD905100007
X-Rspam-User:
X-Stat-Signature: 78z5tjdezcj46k7g5akmg9zousstfkr7
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796395638-592682
X-HE-Meta: U2FsdGVkX1+R8QsrduwEKq0xjDyEUGbZec5RCcyJJnfbdMkORBE5GRoj33T+BVLvUlVRFHmEE2FCPXZsvR9BPbEUPkE+QPy1lfdWOzu89uNDRx3oZeMUUPLK2XwV4+PplsEBx28Uj5ELNNeXZ9bWGN7u/Y/rNeemyw0auLkf0uogpgpo4/XpP0Ji0wQH+wZna2YGeaDVaYzVw+3oOaP6Kb8TYGELicfYaoKDngWVzNnl9Y0/fmeyqOdWIFgFEItj4dUqAaPtdteRcmH83jiP0G18niYNetk30x1NiobZ4y2MyE/L61nUOu7pqtfO8OmtZh9XGoe00zl0BDAwvuba1xJK+A/ncb5Yab++9ViP5HJLLqBkuP6teopVc83iT9FUjUS6j1iznRE/a/NzBMXk85gS8swGaB/z6+iNlDjv20ZX0qhgtiVdkNOdTCMMk8/rhT6tiZ5BRGxYE5hQ57X6cSckiteGqrfiHcWrFJPNyD5a5/4mOjsJHl2olC7upsHgw8ckFmJpRDdU1l649+5pc60t0yG0ZzFASNEh9T75QmLc3HG48d7S5rzDCX2n493M45a8ovbf0kwJiJ5BcrHzbxqdiYkdV6vJiGTU71OrCahX94pTq8nsnoDNcR48s3elUdJwhh2hfE8wT9xog12VSZ1+SDJX9DjlN6VeEcC3KvEDNPIT7rea5gCvKQE4AnOKIEXFuyKzChy189zh3i9W4jIiZjGrlSkaXaBQDqMezs+5peS7G+EbNvzx9z6UjAISNu25QDRydvJhY1usE1dddzIIUVTno0Znz2Cgt++j3Fp37TyEltGPxbdOiV5P14YzrTq/9X/fCksKOFU23Siu6VCvuXzgD5XL+mI6GT+HmMk8lmc+n/Dx/Zc6tH957bz/w5RbKwhq967GyO6kTCFWKBHXSodcOSd7y8LF2Decy32dfcsBDut9Vcmj2yTtek8wB+I0HMm/ADdpl3GBel2
 K3552wRw
 MOt4EWojU7r3X6rzwaVpou9wZbGD71kozYRVLxAtlLbkYS48wvgaqrZ+OVgKTpX6bFQAGIZHJ//YotWvrSGJ4JsJe1R/Azww4G925xfY4+nym21F1FrlNYNVBqTaL0Wmu270hT47NqcTMDkon2WREB2Ot6V6ulSjC4j5L0EPhC4GN+dEOZ9NSo7VVzY+lCexEHgLdPjZlRu6qRDzTUmxbNCuLCdPTRzN3ufVDJklqji4ytuckewiYKoVEe+epRh7sKjaN5LRRSMgOuARAGqe3lqcCTSLal/eNJI9veiZxw8SXmfFv8dMe4ua+194Za8qxM3DB9aPDpYPwZStpO3dvfpAamBSmj75c0GCD5+ozEvXuKIwGk2U/gxzYEZCrUTSwzF7Gx76IYtT87sNSfvtFk5boJ0ZxK8S5eTka+JocsnB/5TBSLdNPRjpOM6qepyABgQ/Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 18 Nov 2026 14:03:15 +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> This series fixes two independent bugs in slabinfo:
> 
>   1. Return signed comparison results for unequal numeric sort keys so
>      that -i correctly reverses size, activity, loss and partial sorting.
>   2. Keep the per-cache partial-object average instead of overwriting it
>      with a percentage before printing the PartObjs row.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/2] tools/mm: slabinfo: fix inverted numeric sorting
      commit: 976ead817bb72861ee3f7e6c769ced846b05e05f
[2/2] tools/mm: slabinfo: preserve the average partial object count
      commit: 3909121ce0942332f021b402b9beea62f6554f4e

-- 
Cheers,
Harry / Hyeonggon


