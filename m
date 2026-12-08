Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B435A606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOGYRgrF
Received: by kanga.kvack.org (Postfix)
	id 721A86B05B8; Tue,  8 Dec 2026 12:46:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D35A6B05B9; Tue,  8 Dec 2026 12:46:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 575C96B05BA; Tue,  8 Dec 2026 12:46:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 203BB6B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:46:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A06EDA0196
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:46:45 +0000 (UTC)
X-FDA: 85521545970.11.5C0F589
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id EEFFB20005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:46:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOGYRgrF;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796752004;
	b=zkPtgNO84N1OKTXDorfo0XPxD1dq9MnvwLijmvPFMJPqQ1mjb7nm37WNh86W65a9qLKtVN
	TXuwd85LNx0alIQgFaEXt/PXjES8EsppozwteNBZRAuE6/9S2TGrsJ1B9Yl8DuAB1j9SlV
	qRtiEHaUTMD7B1hrShl2x5McwabdYO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796752004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5nfAdVKV1pl6iN0yADrHNEtsM3eSNF+QqFc/IDE8Vxk=;
	b=ZmRccT4QhzxWYxfciIkyOYVxFVQYIoNiQMIX9t9IGQcxdzDpI8nCWxSIrFj8+sZ9W8XCjU
	9JG6FLOK4nDrJo6TvMR5Z46oCKNXyRFx+K1cshTBVvMLex5DTEG0nxDHKb5yV4diV52d3j
	kTEzEClPHgsfCy05HpidO8HZzVkMbR0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOGYRgrF;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4885E4597B;
	Tue,  8 Dec 2026 17:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 73A531F00A10;
	Tue,  8 Dec 2026 17:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752003;
	bh=5nfAdVKV1pl6iN0yADrHNEtsM3eSNF+QqFc/IDE8Vxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOGYRgrFLsz9omg1Mrrq9MxsJhCsaPG9lPx1ngMZi47+6j4m9UOszT8qP4zvKH38U
	 YQ5b4PNVbt5F15jdRH06JS/sm1OInvnA9wKnLx0/r3d5t+5JTFMxCqGX7WgcRd3KBR
	 looDpgfT1aefE16PfX/rSFKP8FjGgMTi+gS82QIvIxP/Q1yHmxI2iCXS4exsw7kISi
	 FzwgiNjGOuizTm0M8w6f3q2kdQnUAxmSw9N+K31Pc8ZhDJxJ3yOR6fgC8vcadblouR
	 l7EK0+dPUkho5dtsfnsmDANugyRoUfqSlZTjMhh6bkkTQ0ZZHSCc3GFWxADMDxFz+O
	 SsdS9SRptTElw==
Date: Tue, 8 Dec 2026 19:46:39 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, fsdevel@vger.kernel.org,
	bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axhCfw9CV3ZP8ZKW@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EEFFB20005
X-Rspam-User:
X-Stat-Signature: f4uccgwhpfosxcs1sfjodndekhc3net4
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796752003-3166
X-HE-Meta: U2FsdGVkX1/CptSttNuV5weor14oqrHR9lAYIBDaf0aD6GN244jZvk2GQKmbuhMGAiXMg+fQnllTKNuYjkAY2tZKJZLBEP57LLJYmnHXQp0kywqSEs/+Ed6UqMOaLO3t2H0wShEJPcC9zdBp30H4tSBa9wgl82xbkjTUq82VScupNgMyoeLLT8vVkEAZ5xLrwsbOBTWIf0Z7elBsxfpFS2aVNfMKd9+E2Pom/CEpZFYn6R1yUj2Jt2K0QWG2xz57+k0ZDe4E6IOsmgwTh7C/bQuUN8wmVbtEDeKsFOh+zGWUdUF+uM+UP9kXZjhpO8HXbF2mMcjKKlh9xhl1aXYRg4U9QfKgAxMbKsisHc8kxqkUlV2cgn+ZncIuHOxkptvHZ2Jxscvbp3fRKcXWygH1Ivn/kowY3YxhUKf4qs90Efwaaq6VOPgEyqMf7H7lESVfDxaJHinG2o+edLWKYJCydvBm81XpxHy586hMBdfCGwr1wu1gSQU7V6BXHOjiKBWk47gH5e9zULQ7InCEJb3hS7uJpOoYPRnpyv7GnYk+ERJ/TCZBT5/Fmr7cwt6/UJSAZpfIFqNNMJXzsodqLUqDwgvQFBtHNEGKfyMp0zflzV8R3me/modoNl2tIkmvXOGMFjJDH0VkPIkVwiwTNzZNw2wP0sIfQvaanKHMkuHWDf4I8mUDj8HwF5migizVJcngID4cqCQh2CHJJT5h3fPKmgJd/SzwzCWp7Kix1Q31uiAqUgpqBan9u3KhxTk6EMwY/4IPuN4/kH/XyMi+p5gUU8aTMeH4h3QhLo1eskTC/JayOLC0wlUXoo3TwVnWcgsN4iLDFFGmMp01OCHnwFeXFVCC0Txf8MxllCUqFR/yvZmE5fbT4jslpOpNCNBBlhoI3847on6nI175ZSA0h2sXgsNIlLRU/ICpW23/Z5TrV3RDlCj0/NTnwEzUg1tEAExXpMRxUCnSG9ek7xzlX7F
 qPsVn058
 OppJR2aX+++CIpVwmBNIuhLc4tJiGw3WfacPH1eyfjVpiVtQcGvwXQ/5NkyVufcOs/v7rsInuxMdQlFTusSipcIO8hFVT3/g3dA7wJ+PyYKFWBWsw+PCMXwmv5YRJxlPEfRi1lFT0ZbLSSbWJJ5HPf92jMMV/0dO/en0NKbvSrccEaHE9TVwayEbrc7+IOatqsu0q5efzwh+tilRBNFwWykcScxHgunmKhFofNEfK3Pu8F/hJvbaLk9890OQlPGthYFDWqXG5x4LaSLxQDzhQQRxI60gK0wUJnpXsC59UMBQKD4YmUXYbDY+CBNTaxhVgHMtRmM/h39Kd5FmAUdrsxTe3FenQNqfL1AiWqst24AlpJLi9u+nGQwfRSSeKVier8lJpBdt3XeiJj3eZDPfmdl151W6UEohS76H9Ko3CXyUvRTT1CqCDt2qmb/TgFPpGNZr8DefuvYkhSc5iLqzF8XKeOi7vYa87gc90jecYklSRxAAp08DJAZsIOW8niKdsjf3CjC4wet5lBRE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:27:18AM -0800, Alexei Starovoitov wrote:
> On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> > On 12/8/26 15:44, Jarkko Sakkinen wrote:
> >> This is an outcome of my own analysis, which I'm quite happy about after
> >> all this, as I could understand the role of Cells finaly, and harmonize
> >> the architecture accordingly. My personal take is that the sum is better
> >> than its parts.
> >> 
> >> This is a pretty good ending for this season. I think, despite the mayhem,
> >> it was good that I took this to the end up to this point. I would never
> >> have been able to understand Cells as well as I do now, and get is
> >> value, if I had not gone through the rabbit hole. I'll just leave it
> >> there.
> >> 
> >> Hope this provides some insight, regardless of standing point on this
> >> matter. The definition of Cells can be freely corrected as I just wrote
> >> down my informal understanding of it.
> >> 
> >> Thank you.
> >
> > I think you now sent 5 revisions since a human last replied.
> >
> > Please stop sending new revisions until you received some proper feedback on the
> > approach from relevant maintainers.
> 
> +1
> 
> Jarkko,
> pls stop cc-ing me or bpf mailing list for all future reposts.
> None of it is relevant to bpf.

It's done (the list must have picked by BPF LSM) and in good shape (for
what it is).

I had a hunch given some past experiences that something is going wrong
in separation of concerns in Cells i.e., it can't work in a way it was
defined.

The patch set has been trial to make an argument about separation of
concerns. It has reached that goal with quantitative evidence i.e., it
has really served already its purpose.

The gathered evidence and data is more useful than code here, and now
e.g., in Cells execution can be considered better, and it likely won't
go down the drain.

Here the other option would have been to ignore the topic after reading
the article. Despite all, I believe this option was better take; also
given shortage of feedback on this area for Cells.

My patch set does not have a "relevant maintainer" or I was not able to
define it formally at least as it is not e.g. under namespaces as the
implementation is not coupled.

Since containers are usually a topic that is discussed there, and
usually features are more associated to namespaces than runfd() is, I
guess this is exactly right place to give feedback to the unnamed
maintainers.

What my patch set showed was need for better dissection, and getting rid
of "namespace feature" mindset, which hopefully gets addressed in
somewhere with some kind of more trampoline like tool because the
situation is anyway out there and there's actual need also to patch
legacy systems.

It showed that and capability to resolve concurrency issues at launch
(an example of how to do that plus extensive documentation on
 conditions). Please someone else give your considered opinions
about separation of concerns, and pinpoint the same problems
so that the wagon would finally move. I've done my part now.

Br, Jarkko

