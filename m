Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4683C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 15:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+Gl2lWh
Received: by kanga.kvack.org (Postfix)
	id 5731F6B05B0; Tue, 22 Dec 2026 10:02:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F57F6B05B1; Tue, 22 Dec 2026 10:02:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3C66B05B2; Tue, 22 Dec 2026 10:02:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D67F6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:02:54 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C8E34030A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:02:53 +0000 (UTC)
X-FDA: 85571936226.15.C916329
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2606A2001B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:02:50 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=G+Gl2lWh;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf13.hostedemail.com: domain of BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797951771;
	b=LcApdjapK5iRFDSRlkOIqe/aX5ZjnG2aAl4C3kMP4qaj80csOuKsoDMNNQjs14uLMfO2Ff
	qEWiUVmlpnJXGGcGTB2kt71D8AK4A/iQ2K0/JnH7Hms3B1QftA3hGcxMOCwU7hxyjN4TQG
	raUWuuuEADIitSwz1IyoaV+I9fawAwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797951771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZIIfJOXiNfcBtAPVWU6o6nCkoq3AJwKtea/2C7F71E8=;
	b=Rknkpv5n2C8UAgBRPGRSaQMqPz1S/4tArrMZGOZ+Go0O/AjHVrbCuysNAJZ98skdGorzxB
	V/8QLlYSWad3Lzgx+i3bkGjD1BDTr0FrU3NhJpYS9zwpJMO7PACyOM4XoxwYHU6F3hZnle
	PlOIC5YdgtcTGHxjYP6pwdL1Ugu6IHA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=G+Gl2lWh;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf13.hostedemail.com: domain of BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZIIfJOXiNfcBtAPVWU6o6nCkoq3AJwKtea/2C7F71E8=; b=G+Gl2lWhqa4ZGMhcCi1724YacW
	HbOH0+o2G4cnfgMXug9Z/XXlFSWpUgYiCekfq1YyStf9vp/1YbVM0T3b1GLapbIKRc5K9EiDY/n0o
	C46Cf+bNiHq8o9wRLyEbFWyNZgMlrStktUmyvC0VQIm51KuGn9nHheyT6olzsYASFbosNPHlCFy+B
	/IDO0uY3VHMuyR3bkVgcfqsiySCq6GXMuNMIqC16o2UDJb4OJp2/4oQ7TqiqWgP3qY/70QNdBVvA2
	S03oTudKpNB2yM01VWdD4ehIb+iCAkNEGnEDqiDExURrCLYnm6lyPONoDK4iK+oUqjnqZ9gB96iSx
	vFCgl+jw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Nz-0000000AtbQ-2qXS;
	Tue, 22 Dec 2026 15:02:43 +0000
Date: Tue, 22 Dec 2026 07:02:43 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, linux-block@vger.kernel.org,
	linux-mm@kvack.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block
 devices for hibernation
Message-ID: <ayqRE0ku6lXhipsu@infradead.org>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2606A2001B
X-Stat-Signature: 88k4pifugjcdzmjek8ffihe7d6984bjy
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797951770-585496
X-HE-Meta: U2FsdGVkX18prgJIMl85A+eREMs3GG1bmTC+7IUfvYSDBzpw6DZueY/JH3q7xy5i1QA0hklkAfMpOCZ6AHd+C6dsyzaGSb3JSFNSAaTGwS8MGv25T+/Ct/vCgSh/LaFUEaA/I3LNN/YYKMXcXhAUX0KhuzDBUJ4jjgvpk9oj2ZUkeGVuCVytcefbcGLVdPbyiZWDmffNvFibt/46WpOQI8+s1bzcxugc+c/Pvt2qsgAMo4h9DJTZqunqAQiI0RAdfbOS7itwM4CNzjvWLXAwGQWTMUTh8UouUWIBcTv2+RaUj8xI5NyjNpPlz0cKvyH1/T3OJ4+wlKej+gLAMEJbGPwtMvKwJiWjjuaAQFmDU1nr51MU9K1unBiGoh4dHKGCK75IcuxkhCdH2uZXtNHIlv7Co+6GNx+vhOUnZsg8OsVXAVtTR+FZDRJ5wc6vDsa9o3TEGcro5yXPKMJvsD/Fm49jabeQA6wF8x3a2hdevx7DuKElaprTgt7RkSngCihPYBSKxJDtw+yllOafBCkfI9183h6JXHzDl4jk1EtzqRBu9lXxe8LXCjGANWbrv+Mg0D8355iQOXt1/vXEeufwAXM+aZMCWEi94WDYGWCe/jip65XFuuRg5c09l498n87TahjUu2qFdWnQO22U1fVxIbFlbHEvNjGJQuPk+nArnwxYrg98LuF1R/xU66TsUIMJ1YWwOQmCUNDvTeiYKPGjf4B2FjnW2v6ZbxBg3Uh2xoBRD6UXaiCrrJjA7q/wfFT13hLdpFhLpNQOR073E7LC4+yALhNyrIfayEXuGEORaqNVByMCeSDBDIRTMv9FL/7AYpqC83C1dUry8m38Qxno2kWjjGp4wx6QR/dck6Hvw344/BFwIAzbhfzjckiXhhClZOxpf6t3YzdPBaqmnTaKMXRVmJGGDM1y3nUWMSKnT3GuxWXOrEpMRfxNdc9i8e9AawovqQ+SAx3c0QcZV1E
 XF3q6gNH
 BQl+KcCO+fIExEaKhMtWyJuqmjh3Ipuni5YRILGAQAUatL3ZQLJJOS4k5+zTwlwCAKdyVntyHLa4uLsLx3IbId2334CTsby/GqJq+rcm/XF9ZkHEEdnFv0om6OPS8bXkIZqS8PHh5T+nVTyudXvCYSnIjjB3nUZYGi06w+W8DM0h5ZZHgunHOvJDRcJdx3bCr4yWyFbXvJ4NsbjwPEcDPS70ZJknOLYoxn5c5M3dt8fY8xoRegnSQaFb0K9t7b2Cd3AWFN8DeLEG0LDooVDLjf24pot/P0H/fGa09OuReClpvDGqfHOOZ0nmoAi9KxjdE9bjejM3ghL6JcDDKMqfdQMq6156ulwntHDjfq+E4EVDf8wPDv3jRnaqnl9JY09NEp/6/+gkFtZmYseBv7Vq9HODjJX5T6nY8pTY2NUS+xQjD4keJCBsOn8ysrDTGNm00XwzCfSOmbBjRy172cbEPW7ont1Tz118qjTZ45JzGG5JNwsiuuJP4jm8E5a58WPYHcD5w8RPBnyS2Pu15AQLNcd1xbafHndl66zJ9y+eUVv+VsLeLkvhcxDpKOd9lYhY9/O1zOhdxymgU3clm5JDxALI6juEvnrSYv7jWjLcXX8Ak+SWHvhlHPvDYFEMOqctvge3PTjVel3KxwgNut9NjMOLQFScuUjht04JiPijA5G/L/AgjQ9HHZnFZmwobbi7V6zkWVFyy+cObmCsUEzngJUq6mn47vt7f9+YudfdT6WDwraClCAfV6dyT8bxF+c8EW2nqsQ9finLYJFeHo9hFIvRypUA4c6nNo0eSPAAhUO08kwhEyIJTM4w1mA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I don't think this has any business in the block layer.  Fix the
hibernation support to allow specifying a specific device instead of
picking a random one, and warn when none is specified.  After a very
long grace period we might than be able to phase out the current buggy
auto selection.


