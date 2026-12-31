Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B4D3606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OQRWO/U8
Received: by kanga.kvack.org (Postfix)
	id EC5906B05B0; Wed, 30 Dec 2026 20:44:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5F336B05B1; Wed, 30 Dec 2026 20:44:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4E266B05BB; Wed, 30 Dec 2026 20:44:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 773E86B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:44:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E3FE0160BE9
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:44:53 +0000 (UTC)
X-FDA: 85602584466.18.C3E07A2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 398BBA0007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:44:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="OQRWO/U8";
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681492;
	b=8P6e6kzfqTSQmp2El9a1i0d6uModz/OwtSkbwrWVoBSNwjduyVYyqmD+G1fU11ldoMdXat
	w9gNZVYA9ozv5paW8X134qSxABOzyI04qNHp+ML7B8Bwpp1g4wF894SAIa3brzQ7dniXxi
	t2SR61KYZkeSrl/bzgDbN7mVhxtR3NM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eGbR2bOxFBSiu3/NVtAN0vcRrG7n2TO3Ro2We2bM7Ec=;
	b=8SyHAwOve5wOxtKtlkvKN0AmoVsoDSRTlEsX098a9A1OEw/CcPQqr3b60sxOCuo6NX+cnW
	ppvi79uCf9PrE0yMqHBcRFWgTqLnDFPDBSLZnPbGrrPD9cFh4jick35Ubm526PTirO+kXS
	6db8AdgPu9d57GO8bKb1uGb/huJN6pk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="OQRWO/U8";
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5E63C412CB;
	Thu, 31 Dec 2026 01:44:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F221F000DA;
	Thu, 31 Dec 2026 01:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681491;
	bh=eGbR2bOxFBSiu3/NVtAN0vcRrG7n2TO3Ro2We2bM7Ec=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=OQRWO/U8VM9lcYxqkNAVMcOKW8za11R+c7x8WYvHs2LQKVnM9t8EvrgTEplIbgjzb
	 Lqe3UAs9GRlclwoQj9SLQj4v3QTegmEDQHm7/pdSy9qiotFFvHKDuOjfHrL/4bM2vO
	 eFw3RHaZRJN0A5UbIeSYuV17UtPWP11OUoSmDV1I=
Date: Wed, 30 Dec 2026 17:44:50 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Roman
 Gushchin <roman@kernel.org>, Michal Hocko <mhocko@kernel.org>, Roman
 Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 2/4] memcg: make memcg_wq WQ_MEM_RECLAIM
Message-Id: <20261230174450.8b13b7d046f4b30995922e17@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
	<e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 398BBA0007
X-Rspam-User:
X-Stat-Signature: pbsmo5nt9an5b1e76bgr84adbks9gfkt
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798681492-446275
X-HE-Meta: U2FsdGVkX1/IS06anrGwwHkj1dhlIFQe6b/YfEgwQ/IDg7Ow1tIqec1oRHhAb4e6f9X4Lef6XZ1o8lDB5Sj2Hkc3dIkwuLlscMjied+h+sio3Eva3L5Dn82Algf6eCp/uhvVEzlZ6mpZsvDkaRX1SKet8Os6KKBbCxxaQ4rknk5qzY0jeIVV+qWiRzfytDOCRxXvdYxQHnNshSKCJ1e0aBUsZ1GemlhI4l7CzU29NsgI57bHJfH3gHPm0Y26UE/uDP19OboyWr5a1HkwvT8BsuOC8e0zlvLHZX5K2kYSilw28oBtPwNUZcSG6eP3Z+DEbu1eBi39seM/VlgLLMd/j152QCy1douEGOvvxhGdOgcYr1XnTLwN/qtJJz0T7KsUibkCynvYXMVKqVuYMKcPIerj/kH2Ktu/wU98N7yH7TkYr7uLNauYgIvkUDM3R3lBQKsq51ktGDFKZ647uOWKzPVjEqUYbJr64ldZn2Wv+gEg0ilGvEM4idwFu27gIu2q0VsLimoZ2B9kIOIS0rKjTpDu+cj2IHHEn6va+xue+hGMFvFge9g9tHV37yP4bvnxp7sfBYdcu9Ss1KYmj+uv4U2e4NYGaOte18WzoSkLcPU25z7qNKjYcf8Hn84SvfqIIZEeTfy+zO9oa3Lcsg5CwoFh0RSwkFHH7UWnmMBT6AGSSjcXxb+Ttsjx6ECXrLbKkRqrLpI1xGj2ULarPssR/MewCxnWV1VTCzhmeYWuEVD5UeQxbgZnihT5fOzEEnSyElMaEPZVHCmkwptb65BEhQCxMEPu59RTNssETFVbfGEj4IFc2aAivydUBxS72Fmrgnobk787sZVxuPW2WmJ4MfqzbpRwnI5QuCl1V1M1LfQKtSdd17Rs2AvutCplHGB+zYjUqpFPxhOhegCVh7NgY8jPGmBf3uMrVGvUDWFAZjtcjSoZqWHKgNG0R/gfdlgULcDMw4GgcOLVLffcUMq
 DmNdRfwc
 kTWFsrjmp51t/XGFtST/knTN9APZ5i9mxsFpaVFu4Kv3tm6TQkGsz18CwBpXmzVYvWJkUBtpBOzhobbvl7zQahV4sbN5XF0QAaM5qc5/yryohqXGhyAnqrYtSeomL6v+aJpK3s13V4fERCt9e7muCYRnULCXuyVxNkVL5mEKZXtKPueAhta5v4QhqQWVRn3SPofrJsr9NHrfy1dM3nQDKewlJ8DjzNM+g1pporkBPUpJIzqPt2iflvmQtgzW3AuP5Jkk+gDeLL8KaamwuQaXtvC1N+dklRieZmFh+VAB0SvpONiFaTEky+JiNnfk0rXiS39hCgQOM/Ck4VMS19Xg1C7bwWDSPEgSH3FIHfA/oUToicrUa9zhuX90ztHh5GfEdBQMYpIXuSUmN6x3mio0NruaHC7RrKtJ00nfbHCK+cZMY6TdoYOvQC77lA5tDr9Pzhjneyl/1iO3Pp/6NXeDtJJPWyCWnuzq3dtTZWnHO8VaPX8TNFCt0MdPn+LtumOjbnVzWNfjY2NYbZyGYtytinZSyhA1OFP61HwAhQB4C9wIa0ouAbTL6IrFdHovMFwdHWqThEPBTeTOUcNB7jeceJoIHDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 17:38:25 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>

argh.  cc:stable on all four please.

