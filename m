Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21370606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YiYAb1im
Received: by kanga.kvack.org (Postfix)
	id 0BE106B05B1; Thu, 17 Dec 2026 11:08:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 066EE6B05B3; Thu, 17 Dec 2026 11:08:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E98416B05B4; Thu, 17 Dec 2026 11:08:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B875D6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:08:49 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 14AEF1403A8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:08:49 +0000 (UTC)
X-FDA: 85553958378.26.343177C
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0E67040011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:08:46 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YiYAb1im;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523727;
	b=FLUAKee/f8A1TWbhe1v2AhBkUBrKVnxHMcv5LCLZvHGzUbuwNeV9PPGiGJr7CV/ZOOTmoK
	FLarXwlcyRzzqE9Nk1R9vSYs6raJ2xHGfENpLK0DcUY3Ew2+FhXqSCclJVpIIJuTZI+pbc
	PeTQpLb7rUE+QVMcPjhUp2m3scBCejk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
	b=Y0hotAoQxXyxd2v4WU+mHl9VSvCrG34+rd4HaSv/oeeLQeC6NhOSxVIqdisE3tXpMvVMyT
	LNHxY2cBRpdF6SmsyBfDJ5n6GclKeSlBn5CSP/sUAGwPobGnczqu/pPsH0Bp01aDAmhI3U
	LCK71Z878wBZXcFplWls1ugD/238IXM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YiYAb1im;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4901555e9.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797523725; x=1798128525; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
        b=YiYAb1imuaqWSL7rUurFT7bQVwubcsAHLQ/duWDumiX5FBfIl0a2ypHHUIp1ixRQiK
         jooc0kJPmfV6cnJlbi2TlsKiN+bzv1jT0857iv/dZKjenQnVb7FpfGs6g0PrK/NAhcLL
         NU/RDv118Rf0Q/Eoa7RMJqu0R7QnGVT3Y8vS+SLjzIPWpWhh1mdxiKTxcGKVxO3ahAMS
         WVxPVvXRuij33+FH7C3E6R1J42YO01iYmEY38ubYNDHEOql0a0h5HneS9BO8qXW8tPx9
         b5leHdzREF7nM9ceehhxgcWwpyh6ToerPbVnTvQu3EmeKWmzgVaIfMujslQrpvreyijm
         MgTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523725; x=1798128525;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
        b=d8qNSAa+lorpcw/D15PI3AzKaKd+HgZrSLsOeHZ2N9hBSLDL5KLSw4wk3f+Y5wYTM6
         DuSbYPOH0lKBd8r4CTZ9fJRgihYzH1/cy1MDXKcSHECnostnCY6PpIK4lNT/cNzw3qeY
         2APqvNPYung6Y7pyAyoa1kbdT43EEiWWqDGZFhOYJeTuVqoXKZBum8iqm78i6Q9vxEa4
         gjfVdrWavSvG4XBn8xWacqhWBESUF0eRC/l435NvATn/2otJfVirKHzU6iCxj8PFrbWp
         mchug36gR8XsevKW3q8koPsUQq6bDArNUZfqDg90pyIkSnoXyhW6QzukAutBu+FrKHyD
         yGcw==
X-Forwarded-Encrypted: i=1; AL+hErHSkwEpSOMS/M+QQ0TiOBBJAibL9/SNsgR6UpB5pDyn2tB/nPdGaY1oH7m0GY2l9SEiVDmo+Oeorw==@kvack.org
X-Gm-Message-State: AB4q+uGrlhp/WcQq+Bix6awY6K88lSd3KFke75/nfcffencbH1nsHAKP
	sBTSkg5B6kB2OqcIH7ex/7nHKe+P280i/qG1TtG1+hZjf0TA7JSL+Ae1OWtjQnmqYO0=
X-Gm-Gg: AZFdTZdGSGfqyju1TVPpsLYqLPM5GwyDtVfQOOudXhGN7qH3ZZfY5LXzyqYpOcztPZy
	qYn2JNujsB/OM4pfbdqj60KE6EC0LMQCHc3X/qkGymVyATJaye5qOsjl9k196mtrdOyn2D3rlE8
	88cBu5JrdbUuIhU/KVoL3vgoRzONW3J7IgSge3MotYC2U4Puz1G6J9znEeh1tAWVoo9MF3kOOmx
	YXDmqVJlfigLDuiJ5uKdBkfRgLXp3IANC3+BQwj31slIcp0kfBmKvsUNrEWBAQXEHDz21BqsSMV
	RGeie1kSvllBRSbQCCciFUMBcdG3YBMrdMO0HVzG9X8jbydVh+tCHEw6yvOtpkmEADuBacvgxCI
	SHvR9y9VBjLba2hRZwsWDvfu9sRS8iK1IhGMaTn802lYiUbb32wqWWlcTePmiewAjIXbdYhtlRV
	jTuzuqgf+01qQ9/rm95ERZ+tab+cj50KQz3eippqs38FqfvRnFBtoZi2ZUhd5lMBp28lGO3HMQa
	DqN6TgrBsZ3SZjt9YzUT70DjxEwJkLhR8kq4OLnMr9zomW9XobI5iSZviueYiQaxUZh361HjxEm
	9flNhZ415k6IhrGANyVBl6AacbLJj9/Iot/bOKX/R5HVdf+yLb5n3Z5wh/ozkyi/
X-Received: by 2002:a05:600c:4ece:b0:4bd:84dc:6b53 with SMTP id 5b1f17b1804b1-4bd9e0bbacamr41488625e9.10.1797523725552;
        Thu, 17 Dec 2026 08:08:45 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm56264055e9.4.2026.12.17.08.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:08:44 -0800 (PST)
Date: Thu, 17 Dec 2026 17:08:43 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <ayQJC8e90vQToYhx@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
 <axBrH2pLIMsyra5e@tiehlicka>
 <ax_yxH0tAFwO0UTh@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_yxH0tAFwO0UTh@tiehlicka>
X-Stat-Signature: 1rginshjyr1ztgnp4qaxymzpxzxmrt67
X-Rspam-User:
X-Rspamd-Queue-Id: 0E67040011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797523726-874214
X-HE-Meta: U2FsdGVkX18A+caQctyhWg2CmDq1/Grdi1P/YKtaZ7MRXpVwNlpK/4XtlUuwX63c416+hYJw5MCN7VzFd3ASI4wvePhJtQsR8hrOCH5bEnxvHaXEVrcXUTrJBVQC3EVHgR1+xGnNVzAyzruuwy6Bn2Do0WKCsUXUABH3b+nt523bnr3WgnRx+1dsP5wOMxk/m2rj9B15lIVnjOHqXlkdC2wsg6tzu/SG92u4vyPj9PVn6C6HmB5J8Zl0DmhPtJ7q8gWmrbQlJgEbQBJ/n5b/rXRRAoUKJXAt1VoyTUNamM3FwY4gfFQlBSjhfZDKcvNKof0imQzDNCnHA4aktsVNAIUEByGtYEKB9FLKcbU/MOaWyAWwDr/O3s9W1c0KwMTv0tp+E7bGX67MibURaYe+iNe1b14/nDEHAK7vwVngWgcmWL91elHQ2+EgzlbZtq5x6IZe1wo578Bjz6yVaGjBVtV4ORorbYa3TeYbRZu6PVyGKa1jVaqB/5UrdXr/VH3yh7Ol6MOASL7jvf5QE6Dq6JB1bUgGDn/zxcL3Cp8Wty2K8PO9gEw3NlJuYqotfElj+BFoypCQXwdMV/gu5Oq/8kR9tldAppT4QB4v2MnHxYVXkH9Lh9/9u4sEVWqVNsdn+muih627iXBxZB+gdU1pfc7AShfNgMuKtb0RG4f4ykgiL+adntsYJPqv2SghQkFXSTkC8UsqH2OLuajx8qh1s9Aw9A82LCjfgTNtK20NwScdnRiDrVKR6RWqIMUtZOK0uw0TuQGBLapbcAFdv3GhQ6msPpLELEXoSfIt9s9MyvbUF7grfVor/vOTrv+hOnHmlp1aC7u/nMRrKMOXpNRcmwfNXEZQeLv2YOojdltO3CufByMRDdRkGpL69kelBkpjuDMfxlLXIxUltyGv+GxwrP8qJEdNtKIprShgnKMm/SPfFU3k4XoBeclcAkw3YPXBCPkEKeZC+zS+Y2iQnNw
 fZEUWXZa
 UzOKXHmcU9YGs2inDybLutS866lEE4d1KsQq5OqfngtdhSWU3Zth0b2WerfTS5c+Vek17b7u9GHwdc6mfaS49C/wlOq32Q8cHnlrW4xS9M/1PXuc73tg3I/+lqa1pWWwHmK8Z9nILf8PrXovWkjy5FGZEvYnmzgbw47O8ZQ1tfx4l6+cgN6e5K4N7Yv13DDfOeM0Z9cqZdtMC7UDK8s5a26wdj9N2SHggb8otiO0fLzCokur3WtaO5KVo3xVWxaUtggUJpb14DnCwJEIM0HUmACruQ55IkQ4R8uKQXjF3V3aZ8w7WxclHH1noTRmk3jHfp69kMmLt6SR827OH1Gdiz+oP/WdMOfbzVRkrhgaSmXGVMxPymukHTXVXOp9BXhAomia+gyHPbvRKI6wp1mvGyjMFkUWf8t4RE7V1p0hP6wsCotdMkOWKpnIkIg3RQSVPy1Fg2CGwkkwRGn/aaMn0swRh7PbM9dWS8AXZUNQbPmOv3s8SYnUxbvsJc145/6GScyGkwINOfcupZhNbYlqKWCm+HIwXl3gsGU8uUK9fL7Gzx5fv6zQgvJaqBqlQeydHTUwW+qRD/olcjuk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 14-12-26 14:44:38, Michal Hocko wrote:
> On Wed 02-12-26 20:01:53, Michal Hocko wrote:
> > On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> > > On 12/2/26 10:53, Michal Hocko wrote:
> > > > Hi David,
> > > > these are assorted oom related fixes. There is nothing super critical in
> > > > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > > > feature) situations so I've marked it for stable explicitly.
> > > > All these are based on Chris Mason's reports so thanks for those!
> > > 
> > > Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> > > stuff that you could take through the memcg tree?
> > 
> > I am fine both ways. If we should wait for the next release cycle then
> > take patch 1 at least. That one doesn't have any dependencies so it can
> > go through either your or Andrew's tree.
> 
> I believe the series has stabilized after some back and forth. I will
> sit on this some more and as nothing is really urgent I will route this
> in through oom branch in the memcg tree and will send PR to David later
> on.

pushed to memcg.git oom/for-7.5
-- 
Michal Hocko
SUSE Labs

