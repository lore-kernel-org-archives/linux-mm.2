Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5904B606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:11:10 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 6958F6B00EF; Tue, 15 Dec 2026 03:11:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66D976B05B2; Tue, 15 Dec 2026 03:11:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A9986B05B6; Tue, 15 Dec 2026 03:11:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33F876B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:11:09 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C0D5D160647
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:11:07 +0000 (UTC)
X-FDA: 85545496974.30.BD085DB
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf04.hostedemail.com (Postfix) with ESMTP id 310EB40004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:11:06 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf04.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322266;
	b=SaAeTXOjKw3n+BWFpphnDTsrLLuoMDiPlFX3v2ldYQg/be3ykspkXgtoGXoHvkmmHMX8zn
	lm1YsE1VLMTjjd1nP3MBCM086sSqsxpwQ4LQ93QtAgr0odoU5WLqWsGZqT/HbY2OZiSk5e
	A7ctnxEAoHTeII1Jqou4OE7+Aqlpq6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4u44UnTKKETbwIj5jyU6jO8QUSnGUQR3UqMZzJoKT14=;
	b=Lk6fB9bfpG2DOJpibdgZk3cFeWP9WKr3rxj2HA/evPpgb3FqjA1gEDv2yMoYaeJANRZNq4
	UoSwOtSjyEStjoF/XKQaINgvcOkEtylHGjTN5+FcC9TdplZocST1TGfmddTu62OjfKjK8T
	vYv+CInMLThoMtEbN4d98cXsvExkDEs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf04.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F313F68D13; Tue, 15 Dec 2026 09:11:02 +0100 (CET)
Date: Tue, 15 Dec 2026 09:11:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261215081102.GD27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: krskhhytx5quqqdoq3mo3psma6715ogh
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 310EB40004
X-HE-Tag: 1797322266-764950
X-HE-Meta: U2FsdGVkX1+K3p06P1CEuLRUAmO0CNyW6kEjQmm5Pz2QcQwIH/OKuY+5q7RQvJ8GPVkFN/43kBXf1txuL1ueoDV0DAta4fV+TMjXNBiCF3sj94cNwAoqO6Sr75ZYlhAirQEAq0oraQvrDuGAt8rVDHTFSW5smswf2IcSUSghj+v0vyqw2Rh1BknNmxDWpx7zFh7DM2ob9zWR8S7dz+AjARXjLQjT7gnZRHo7KMw6s2ZtnsLiSoM2kwKGi8rReVYDhJB9U0AWuZLVCITejDBRtPx1jQSkndtzrlgi0eR/osS/OylW693L4eC9rAnNMh0U1BO8QWODYeBtqtojpA0RaNSZWTOFZ/vh7B+04uo4DTTUWDe90rUrploLI5ZTbdEauOjp1nzJ+ikzsQqcb4ZNSDioMtUDz4AhaxMg8qyuYmy2j1YVoLiUcdvYmwVEar+t/sWJ9tjInvuvS9ckW/MsvDzifobVoRpSJ6DI5M5B5cMv8db6QUYEb7q0ek7qR4HfxBZGyrrE7OapiCCKAiFmofSB8/G1SDK44I55pyHd8Sv59EuSSmXxFSDrB745oJYTeRc/aCGHUwJcQu5zxO6qM//v8+2aUMpG1lzURuOacHWxG+ggDVlhlTqpl9bFw5GNURQqfTppk5O9K72SDWBrOManSZy6gY3gjL+LphDn2lFRy4D5r3V7bNOMILsqm8/97niZVpcuNUJyYz4r/fVoB3FRwyoNa5cqeqLVibkpzsVm70ARymiWo9LAB8c9+Q/sYhxXiKruPtALAYPmP7xws9Hne9DC5OrgY8B0rWd4r+x+xxLxAg4E1xTpaL5OMbnup+DNNVlAAhAiLJNtcWefzebbqW/VmbKituKXnYdz10ebAu0qJ3bQCm8iSozS8I4h3usqDswuB7msjdJdAfKXjBdDDMOkxtMYFVmi8CD5F3BGvheq6AqwfhU/x4ozcoEvS2CcrUyGX7850+xRl6K
 pVZvzvL1
 0KlccUMOW40gIrY/7BXiD+2ejgHbRsgvj7nH+RPZDDAfrV6kBPXOEJoyeqdcPmcbRUVW9h77JY1nPAdS3pYj4oRWcil56avluofxBqSHn4B+TnVyA/sDRqBofmKvyCpndS44i1lEBTTaB9m3Bhk7vKV2XkHRc9lbYDhzg+jG47mgCGgs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:56:10PM +0100, Christian Brauner wrote:
> FMODE_RANDOM and FMODE_NOREUSE are raised by fadvise(), f2fs and ksmbd
> and only readahead, ceph and vma_has_recency() look at them.

I can't follow the sentence structure here.  Is the above just supposed
to be a list with a few too many ands?  Or is there supposed to be some
sub-grouping?


