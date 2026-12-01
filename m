Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48CA5606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmqrZS9E
Received: by kanga.kvack.org (Postfix)
	id 5C5206B05EE; Mon, 30 Nov 2026 22:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 576456B05EF; Mon, 30 Nov 2026 22:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48BE56B05F0; Mon, 30 Nov 2026 22:18:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 268D46B05EE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:18:00 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 129B640D38
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:17:58 +0000 (UTC)
X-FDA: 85493955036.16.3289BD0
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1B21414000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:17:54 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JmqrZS9E;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796095076;
	b=W0Ka2b3d10C6jVItHieqIgjA3vHHn/XnxWmDZvztvgU1W4Gh3LbhBm+kB3XXDppE8k17J4
	BlTTEC3alDo+i+gVDfd04I3i6lqNnleFc3OA7U8iSu0CAB/3qr8a4vCe1S2UsWZAqvoS+1
	0uVmRnOPWiCK7uYSBDqf6VseqTod5HI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796095076;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U4bwHEJnEr5YntR+LRcDP9tzOIXjLm03LIwmQo9ulqY=;
	b=zLCsGGTeDdJ4DAiYEedYTrdZD94SZo8Q9spIHChVubG8hMQo/XEmh6ngOH3nWJNipKv30J
	XVIINJi+QUyLtgEICaL60vtIxYOC3jRWo1dwWcEJHaeUn+Afnk3/QQOj3yVhg4iXFPGRpE
	+UahbLdO6dd9QqTvZvL5WSknpZ2dXUI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JmqrZS9E;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gDA9SYXSi1NT4fCl8ac3tyf3lgMyAZwIGT/gK5y4TjM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095072; v=1; x=1796699872;
 b=JmqrZS9EXgPmizJ8SHjo5TMndtcrE/uwc0wZrpKfh1GkY1/pHgzAE9K5C0IcK67/9vxzF2ZM
 pN+bgc8w6gVD62ThJhhCpd+3w1fxljr7LB4hDZyfJ4FYu2kWbO7PdZDAcxfPNosV/t788/4eyOb
 M4j6RD0A/WJbR/E5d5Cx4TjQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6a03589476ae670a;
	Tue, 01 Dec 2026 03:17:51 +0000
X-Mizu-Trace-ID: 6a03589476ae670a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/6] mm/hugetlb_vmemmap: remove the vmemmap savings boot
 message
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261130131947.62012-1-lance.yang@linux.dev>
Date: Tue, 1 Dec 2026 11:17:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 songmuchun@bytedance.com,
 osalvador@suse.de,
 rppt@kernel.org,
 david@kernel.org,
 akpm@linux-foundation.org,
 qi.zheng@linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: 7bit
Message-Id: <C2906646-B8AB-43BE-BF16-A5C0F6E05DFC@linux.dev>
References: <20261124110530.3004071-2-songmuchun@bytedance.com>
 <20261130131947.62012-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: gozx6c1xghc38fqjzw5enqyaausq63b4
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1B21414000C
X-HE-Tag: 1796095074-753796
X-HE-Meta: U2FsdGVkX188tbJlTsHgrPS0VO4uAQadQdC22xi+L3u1zFw4w72ye+CMHLSOuaafiNUs5opPooGB5fpkeP+SoyqL24RJa5A6MX0RN9hjCu0OF7UBlCAb279KaB1MgXmzbXD0rnrtT+fpeM0FuiYUVOh8/sUlDZOGtffO6Bd71YjtH7bMnU27dSjvffyDRrqAbtrfsaCZ62xP6rp0zZsr7ZC/EY49BykmF0nB3xIHj7C1ITgm8JQclaTTIxuiGaNTbJc8UaX5N6NvyT4T4phO1cH1Gt99/isx0emXXoM3cq+tj0LGpdqObghXh4r3v3NNSaK0EcaFmv51g1hEIzFhsHVSZpeBTdBGrYSw1nC2VXfJK6HvlrR1aKax5pcmqPBk+AvStyrWxQqqemTO1UjCFJdhIxyPEXn80JG4RVCngu7Q5OxFIbMreswRwUIm94vzpNPRB+c/bG96WSTBFahpmnWwQYJDcZQMIspg/qs2KIm0J3EIw3HbJbf1eCqvwUyY7qbTHJCa/qo0eHrNwT+GKFWWDMW9v/YAMwzFCBYUjWtFtVmZdNS1GyhqKatj+y7d+nTLBH3OHQtskvpVqEi59XHYx+OKzMvqMfsRoVi9+bQxYSjvhyO57/BUeDZ1AldhC5ApkuKF7HnW+mvV6lGkbskYW2RRLuaBj+OsSFDK5FBVGEN6iopVPzl2wvEa7NO51okw+E4TZH3y5PxfxNqKwphpPQpckNufRHjYTONAtBHiSKoJ/mzdJ5756d4io8JOToCrLQCHqkWoN1hFSipXpiPWnPdM+XzYBVUqtVPZdkmSZiuq7YbLX06oMtrF7xX2eGkg72gmKDcDszo/E9tVnuRWvB1Uap9K7YlPD9aK3vmuUXk53R7gKlwz3wxaAesNPfY+dmSgJ2JixIstgiuMLGKRuVjVTn2McR+vOxQujO1x16gCWAYow+2o+xcpiTehJzKpjBd1sDw59TB1o6/
 88+ANFfJ
 MjUiRzR6GHLksOgxQs0fXl+uvdar9F8UFVUceObeT8+eT+Kom4HMXNotnkd/lC+NSIjp6HqtPJNJyQY7/iKqDztSjVzQVDr2m3B1+hDdPM7RZk/y9oJl+YfzG7NKDXsiCreWTkaXCPLOmTXHN5JsZUelBRyUmFCB4s+smO6KurcciM+H4CvIcXkHpDUWjKiTShtKvIccxXKphpQdGz57PUx6OAca+Z/vbI/fy1N1ZXauCgdBftv27Eq/8aJUM7GswaWo3dfKwm+O/r4GtzDdYAqrDGpim2Ljfh5jCZj0OGU/UJDF1ZOI5XP3AH2Ezz5ZLmwQU7DXoUeaRCWoYBCtRB7CKWG4dP1LiHf9gMMx0t0O/XI//PoVukXd7Jr/RjxHx/r8bJ+c8z0aLK6l7Bb8KaxkdXesy7pLsfWmAFNaGCATYVeJk9PzFHsdRSiTdSIPF3A6KHsLGZqxx8FGeEgjQirfjHQsJxp9WcADJ5cBBFgoi+7gEMY1Q5NCbuvIApuot+e5WjU2bLBhkWs1AlB9fMg5ZRwiEOrnwPAJj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 30, 2026, at 21:19, Lance Yang <lance.yang@linux.dev> wrote:
> 
> 
> On Tue, Nov 24, 2026 at 07:05:25PM +0800, Muchun Song wrote:
>> The boot message reports the potential vmemmap savings for each HugeTLB
>> page size. It is a static estimate and does not indicate whether HVO is
>> enabled or how much vmemmap memory is actually in use.
>> 
>> Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
>> and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
>> for the actual vmemmap usage.
> 
> Nit: these totals include page_ext allocations too, as documented in
> mm/vmstat.c.

Yes, however, what I want to tell users is that if they want to see
how much memory is saved after enabling HVO, they can refer to the
statistics here.

> 
> /*
> * Count number of pages "struct page" and "struct page_ext" consume.
> * nr_memmap_boot_pages: # of pages allocated by boot allocator
> * nr_memmap_pages: # of pages that were allocated by buddy allocator
> */
> 
>> 
>> Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
>> only used to calculate the reported estimate.
>> 
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
> 
> Otherwise, with the const fix Sashiko suggested, LGTM, feel free to add:
> 
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


