Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A76BA606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BXYOs/q3
Received: by kanga.kvack.org (Postfix)
	id C6D436B00EF; Sun, 13 Dec 2026 21:42:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1D9E6B05B2; Sun, 13 Dec 2026 21:42:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5A896B05B3; Sun, 13 Dec 2026 21:42:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 92E1D6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:42:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 256D8A0215
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:42:00 +0000 (UTC)
X-FDA: 85541038800.15.D741917
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2436A180004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:41:57 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BXYOs/q3";
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797216118;
	b=45pK4uZEHIdRAAytyjkLtenhDPCr5NnbtlOQR4h/23EWTzClnJEskZYXRemQIEZ0+WueFK
	PDEXIFJKArbeLSzuJgT8BNcZh3ZeaQDCgkYijq66yYjOMMEIBqcsWspdfDh96W2cqLJmo7
	3lrJOHGq2uul+y5WXlkWKP6l8YI9zXY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vLdhKbP6IWTb/9GsUVRzoAMl3iYXjHWyKokcPtLPmyw=;
	b=eLRne6gVej1IE+q20wThuBcIlz6uYwnAiZksBOYN3r0HwYgUYYZcY5w2kCFYkXy3xyrpkq
	JnTIrW7ExMr3CKGJwfW9SULi4eR6ZbFoPxDkEmZ5ni/HGP7pxvdexGNIFNZqNKMabeNgHq
	QgY78dXYOMLb5K0Vyk/ZcaCbBPACtZg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BXYOs/q3";
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0YS/pdO4j8l1fZggY4vxkDFprkVeaiRBO8xb+cCEqsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797216116; v=1; x=1797820916;
 b=BXYOs/q3x9Ig1nEOfYEeUHAKq8h0utgVrhYdC+i3Aoi2lZG1qAqft4iU/K/HK9CVgnqI53Jf
 YhUFvR+Hx69kxBQ+Km1BwSIQ3WTTksNQ4tr0jSVb+Uvq3Ja/uw0xC2fH+vYa7U4pjXzUaR/Cwib
 ztEr1lszN1zMr0At+wqWPqZY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 226c19252bc84618;
	Mon, 14 Dec 2026 02:41:56 +0000
X-Mizu-Trace-ID: 226c19252bc84618
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org,
	ptosi@google.com
Cc: ziy@nvidia.com,
	hughd@google.com,
	catalin.marinas@arm.com,
	ryan.roberts@arm.com,
	will@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	mark.rutland@arm.com,
	ljs@kernel.org,
	willy@infradead.org,
	mst@redhat.com,
	samridh@modal.com,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
Date: Mon, 14 Dec 2026 10:41:48 +0800
Message-ID: <20261214024148.71062-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
References: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2436A180004
X-Rspam-User:
X-Stat-Signature: 8rncncfri5heo4hfs1coe7hb6wxxptr8
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797216117-493230
X-HE-Meta: U2FsdGVkX1/QKZloPdl/EJ7ivQT9tLbrecv03jfb28NY9WIDG/Ti4UywvXtwyGqyAh7X9HPoykswsD2Aey7Bgrca+HdAj6ObU8GIf5C9s2OtLZxjWOqP8teKLzDtAIveybmsKkR6X5BqadiHemlBqOwkUrpqN2ezWod9Dt8dwnGOB3fHC22pbXEV2AmTUIz0yNHP/iUoW1eoOT7i3OgNtdP//W1dPMpOnN3cr4GK6V7StLx4lJJADdNJnwY5f/ej+4QyjGxiCvSs78pLlvrcaX+SX7TGjEuzwcmlYxA/OF2YVQcoGz8yQVu2LFmU/QcyY+yVBEf6yrgYIBE+zOSxWXyreU/l81mHruXYxj6CYImger+0/+NMYWQaE6DtoJ6zg9LY3Euvb30gqF1VyUIsNZuLgkMpdvgq5rRa3eaynjLZdIDKK9gO/CdKtoQim48InVWLYIUv2Zpr/bSJuq477cdyWZam0q3M8kl+jknH/tPe3nGVcCH0GMfxSSWi1Iu7m57GKe5iEKb3x1cx4S+GR+oymRT3NQVSg+0y+moi2Tn1pj0g7I0+3TaZHvhcEGWSkr7rkB+GtMdvHK2X8IM9J+S+cGo5Vcrc7YkqJQEGWJzUqE7p0LNTeuBm/3u7fFmD9DDIY3X1LQNrkmZwy9P/EyUtQt89LlLYMTu1bmkmqYyOl83bHp2z0KTOKQgOIDNZ+I718rPa0/DYiw6dQqu2uoJg8c3xJsInhhNOFtSSfBDr5O7pdjZiXyt4AzYKimvsB6jaBK7pSeBxclSSXlV9G29TuPmD19I2FSbPUemVaZ+eFxrYMLAWqF0jX3SgHglu+V8ZGAxc+211HDvvzChOJtME7lXntaXKleAdRGbt2AYRKBFRxSeq6eZcH/pQB5+08iBgA+JHxFgl/jE9mzwW/qAOzChtAW6lpmfflAY4Oy/O0YoQ+st8EA1OCVmFrs3dS6QBeZfhxM36eFU+6JW
 CiJcUowd
 YSvZKqfoqFoGoWA7ROoCLYYf33aGBM/7474PcVj4qUlWS7rzSB6Ff9PJ1eOwPdNKRrwQP9o4XtumK5QfyyGwx5aoIrlluNWUIWeoKHxXgcPIVI5sa5wBJnJKtAD7CPlD+S0jjbW8FzVxaxfuUI/Uz0VUT1Bcj6u1wrE2DPcxchcUrIHYyKXZ8rOlcXlCer/FaOTC4L+SLs53A0iHsGZAyzDTfeoGyAQyKtnHn1zRt3RZQ3+WPtn2oioC/pm/liyieWCpQBJSx5Yrc55jFvt31G3uhdzda2UnD+Siep2jY1nRhGvHKQj0Ka6CQCvNbVNgs7MibVuo9mudTI4tne0oyDfN/YRZWFLdtfCaV2tsmTpHiD+0A6ATh1JvZCOi2AJZ7hCchBZWyt6SfKJ8S4h3RX5nrFbt/zkih5/NyXnmdWJVO4ZSBz29YCm9UVthza6T6shbcUG3/IB0n6GU9OGD0O+1DTdFhcL7aMYp6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, Dec 12, 2026 at 04:57:10PM +0100, David Hildenbrand (Arm) wrote:
>On 12/11/26 20:45, Pierre-Clément Tosi wrote:
>> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
>> 
>
>Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
>of that already, no thanks.

Agreed. Doing data and tags in one pass is nice, though pushing it into
vma_alloc_folio() gives up what folio_zero_user() buys us today ...

A few things come to mind:

1) Zeroing after mem_cgroup_charge() succeeds, instead of clearing folios
   we drop on charge failure (and repeating that across mTHP fallback
   orders).

2) cond_resched() on non-preemptible kernels (clear_contig_highpages()
   yields, tag_clear_highpages() doesn't).

3) Keeping the faulting page hot in cache by zeroing it last
   (vma_alloc_folio() just zeroes in order from start to end).

Cheers, Lance

