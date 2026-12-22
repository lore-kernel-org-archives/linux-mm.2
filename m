Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABFC6606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JZFbg3KA
Received: by kanga.kvack.org (Postfix)
	id A85216B05B6; Tue, 22 Dec 2026 15:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A35F86B05B7; Tue, 22 Dec 2026 15:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 973436B05B8; Tue, 22 Dec 2026 15:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 782906B05B6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:41:16 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E370AA03B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:41:15 +0000 (UTC)
X-FDA: 85572788910.11.7A355F1
Received: from mta1.migadu.com (out-190.mta1.migadu.com [95.215.58.190])
	by imf17.hostedemail.com (Postfix) with ESMTP id BF24E4000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:41:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JZFbg3KA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.190 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797972074;
	b=QrhB6Ljhsk9Y4EE8LYun0BZk6IJe55GxoZoRI5l/Ln2MtNOAn2vJXtU9gej8GD/V5ExX04
	hevhCvvACiyW1P39zN7LGx/F8YrBYltxmykZrAgmJD3gd3ayJjKQnNDHsyFPWwibtt4jL+
	06K/mcSL0IqV1MA4Rlt6scmdSAPfV9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797972074;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KKLzuD26wZbkj+ivU1nmpUWegfBrlQoCuE0iadI76i8=;
	b=MjuDk5cbrRMQ97SYooJuEwe5+q80yKsdAHTbUcRiQecOxhS+0isi7MSYS51j2OGBQZKsW4
	2IYiUmQQlQvph9JoWbJd5Da9wUzusNLFg2daD3i2X3bllg/RpHNED8U0+HukPwxnUvM2DB
	1+gsozlEFzs2GUNewvmTuqMGAOLjcz0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JZFbg3KA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.190 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=CGusTMcWL6nIY12rthAriChYC1PMCH6e2p3d7sTHvc4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797972072; v=1; x=1798576872;
 b=JZFbg3KAolrBCwXHld4+jNgAgSs0tinz2MQasmdcFY1jZQUc6c1YFIHWVbtwT880LM9KR83E
 n/cPn1GlFaqdK32IEEMi0azjdFKG2KFI1mdGgBw9/pdyS5+L4XnmienqoPCISY9bui9wlkirF/5
 v0sSbhbnCsM7U7q595Y7HQk4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ea0ad56b1f96031f;
	Tue, 22 Dec 2026 20:41:12 +0000
X-Mizu-Trace-ID: ea0ad56b1f96031f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:41:06 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Christian Brauner <brauner@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/7] memcg: effective high limit that avoids
 isolation issues
Message-ID: <ayrgIugb_TiOEfjc@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <e151448509b02bacf3661be14d6539cf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e151448509b02bacf3661be14d6539cf@kernel.org>
X-Stat-Signature: yza8ab7xpac4kfthgdyswxgdq99rmfps
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BF24E4000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797972073-318761
X-HE-Meta: U2FsdGVkX1+zG3nhdNfvuYdZdLfudObhL0vU07jP4+/aN4AKhxB0xf+PwDaEXj/HidqI/pw6Va6CQiBelAh2kxX7aVw1V1MhZF2Ph9fCmzreWzwprBe0gtmCKvFncNTXOtUbGs2Nfov5jugOjwTwd9qVSU/9Nf2lqTCvUabOhtlf+Gb43cAjuBtbx6+krYqiynSR99f/Leo/iWlFrCToA90yUow0yNENrK82PHD9t9WUXOjvfLyLxCxWaOsWEWNbX5lwkgW9IM84wl325HlZRKj6J7GkFn5jD/kNi/cEshIIJsaRaK05fIdmPk23PDiZSZYHcOHcBtHWjIEg8O/bj2HYU02mZj6uSf6krb5oVBcTewtGl5AwOLrjXd9FvdLb6Nb8Nkb0q/2bjF/NNHhcHB9DBq8wpk68VvthnXoJd8KphrKWpz8/MoH6suGccAI51Vp/qR4SN/WYRbFfcCRhMqwot1GwnGanC/+gAZ1sl/BNlSuxOR1hPKiQvdEzVaYxnzcviXs4KVKQ1Tgl/AyFs/bcOZNdbR9EEw5AGANqjAuFMU/LYtTIcMh0JwkIOUf025PK/2KQ0iOF80TvTlTuoDozjaxt6xh//MvIu+3OWLp68AyY2sRKnEdACyg1upEFt+yYec56hvW24fN4Idy0kLIXTjel4MWeOh+PNdoEjrB8DXd5W0rCkIWi7o0ykCV4DIu3bl0Fg5sGKIrnY6vuawg9jUO795bA883EVT8vfcD+BhTCGcImaagKrcweZTDJEUhLx9D8wO51qe4y/elkzaCUyHoeOP5+h55XKrcfLftCWavku6eHil+nFzlxgHBJefchaKfx0lFdrzNZ5b53VyhpXZ0prSJxGrDHdKZbWcTfGvmvNad8iAFZQZtRKwDafmZAZDSxE+n7aAUXtOXocOQBezQ9lq/xhfjcOpyuBNYXU4EJA7ZGajwO8Z5sNF2F8+sOq9+nUtZQbrNTt+S
 xhC8wgb2
 f/LGCR78B0oe8X3GkQDPE+atvpwhtYLixEuLjmBFNwwTs2zaEmVWq+5DDzC30aghEtBH/LOYRoG2Biohw6SQXYD3/FBjP81205N9lFtu7ZZqqoKpDypr5o2iK2+U9kH1El4P0RJE45FfxnTj7OrkKzFj34csWi62bi+mjKjOfyzjpKPoZd5L+vqtwgMgCJrRj8Zd7MfzvJ5m227coBw8eZK4HPxP/6zfFzmz/4cTIv/VBvBjxtEKHtaa85BOdbldPSqLlvUJpkoT9H4Mi2dhTGjophIgkgHSnjbgoKqKvZ9fqgbsdNREonIKF7wqFZja+NEwMN0nUWYjPHsz60KBWOlqPyl4VAzvysqLH4jK9lT6SKMJat2lFA0SBpO9wXqBIzZvji+0GTtGQuYVgZHOUD7WKPQo6C9BUD3TcTwJS65oX3jEMHlaJDP7CEH0tOibsOuBbNbGklir5UMRiBKb5GlfiyCC/tU0oahW0lazSFPxqFHE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:31:59AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Sat, Nov 21, 2026 at 06:47:30PM -0800, Shakeel Butt wrote:
> > This series is a first step in rethinking the memcg high limit around
> > isolation. It makes memory.high enforcement asynchronous (to
> > allocation and charging) again and keeps it effective for large calls.
> > The task handles the overage on return to userspace, and also inside
> > the operations that can charge a lot in one call, where it holds no
> > locks or only the locks of the file it works on:
> 
> I generally agree with the design. I'm not too familiar with the mm and fs
> code that the hooks go into, so please read this with that in mind. Note
> that sashiko found an issue in the filemap_read() hook in 3/7, which looks
> valid AFAICS.
> 

Thanks a lot Tejun for taking a look. I will resolve the sashiko report before
sending the non-RFC version after 7.5-rc1 is tagged.

Shakeel

