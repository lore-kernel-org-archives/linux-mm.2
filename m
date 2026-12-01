Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C64D5606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8oYbpsa
Received: by kanga.kvack.org (Postfix)
	id D05AF6B05F6; Tue,  1 Dec 2026 11:57:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDD226B0643; Tue,  1 Dec 2026 11:57:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCC1F6B0644; Tue,  1 Dec 2026 11:57:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 993D06B05F6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:11 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0D115140F2A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:57:11 +0000 (UTC)
X-FDA: 85496019462.20.D71701B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 563D820002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:57:09 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J8oYbpsa;
	spf=pass (imf13.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144229;
	b=TUmIW53bJUQu5ZDlL8l/oNyAkRWCirXJmHIfBNdzklo0ahFf1agHQJdJPAZeSsTcSuFgKZ
	Mq7sqoIESrWj53eICGD5NQ8Oy+RNhzpiTOXy6uZj1BP6Klciqg2Aw1HIV3AmLmmIPGQMZf
	BX5nOEIF0UuR84gexP8EO3YoTQ+84BE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LN1na3CoxH5pRcRoXb9nfOyh6Ikqiofr4qeFqtyLuTA=;
	b=btEghmheOJecmYIcmTyQcDyglip6QaPf/9bW6nxCUWXA7uThVRtfztEfIcUST28yOrjmpV
	3DsXX6J23lips2TJxqBqwZtAOmQJgXW/jX5cfNWmV7sVPT4iT4clBJ8vwXUv9JYZsOVqLL
	mn0lxnZNF1M0x4t/K60habEZlFc1Vck=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J8oYbpsa;
	spf=pass (imf13.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 760B44148C;
	Tue,  1 Dec 2026 16:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280AE1F000C1;
	Tue,  1 Dec 2026 16:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144228;
	bh=LN1na3CoxH5pRcRoXb9nfOyh6Ikqiofr4qeFqtyLuTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J8oYbpsaUNCHZFZh3CSPI0czJUBqfm0IfVsfFA0mNcgf0G82eTAsoAZFHAwvZf3KO
	 oMX3WJOowmHf4ER19wYS0kcdpXxehSJEbQFxoMz0f+jNboF6QGk9xszsL0zE9p4nGW
	 lt5yBVkwFjyeOzOd74EENbSx4zHiGCR8lOqtMNUEKj9W+ZUjtedqi2JCELT8IPba13
	 E7tsf/vnkPmqEDM6cyYVsdZhFvuvO0GDU4BbIkGBPGM2qlLXyglfNINrA1wOaqVyhD
	 dNAw6klpXTI5n90wU2kr7CEh+ju9P0Z4hRGrQ7PKJeaWZEqY3agb0ofgyJqjUHlZuZ
	 71mUvdXj9wEwA==
From: Danilo Krummrich <dakr@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH v4] rust: alloc: add per-task memalloc scope abstractions
Date: Tue,  1 Dec 2026 17:56:59 +0100
Message-ID: <20261201165659.1277400-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-gfp-noio-v4-1-0f67ab9895ab@kernel.org>
References: <20261125-gfp-noio-v4-1-0f67ab9895ab@kernel.org>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 563D820002
X-Rspam-User:
X-Stat-Signature: zg63ty9hszxdmd8gzkryy59tiwzihbmr
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144229-371942
X-HE-Meta: U2FsdGVkX19ZAs1zX0FguGqdAzJmt7VaYdZyhz5fczZ02WOWhPNA8E0ZSF4vjFtj0QAu6cMXCdxXESur8e77G+G8ZMmoneWrFDKbOKjHPaX31A6AXb04E2q5FyVUZ35BRyuYn9N5702wm/R/wHAH+B2NC4AzSA/vw+jlt1ftYUpZTYEMFz3zRhSm3io6QmcgnNS+jMTOwdzClM0PZjUg/zsc6hG3uGGkfcMG9ClCephk2MwcUVx/n3/JtCyJ9hHyMfnYlM27GHAMXflY9Ch3aoiR8bef5hXUpuGY3c6kmVC5pqMmoOgMwNfHuPZsi5tdl81vNYzga8xttLpi1UZXp1vTMY6wOVhX9nlZ5GwhekKAvSiNyVfK9+3sYwO9f51dyv99HJSZtXrqSbaxWCZvIcSfMmflpXUY4/uoxL9kjJJVOCh2k9jrO1eAblgUmP9LdvmyANVV0O05Q5/prsGjfXn31Pao/026HZtZ9jWuNYeepTEe4jqetvF6K9MOGTt4z8sT9BefUGAdXB6QPbUsTpog0Hn82IspZMkQWLRNy8b79r7d1sQ+UmTE+Wd3TqjFX4Uts0tseDtZCEcJ6usiqDb6wRgLU+2VCLLmIqN5TNsywXe4oh1+hnSHTyrtVvQRIK1FBgZYl+gnLNdF4xnBPip19NXcUfcBdkHQZdFK30FaF6eU7VMDqnGXCT5oCab1D++ZSCXmEGAU4zJnMlM+Pr7BzvaeuVvBZswt1cz7rwW7ByRR7VjDQu1Bp7mgP4kSSAkvDE0fJuh7aGgokICXuEffVHGcAwBKkzKZJVks7T0eiVdnHKMJ13iXlRmUEYq1L2Q2PuAmscdBfZKGjPZhMwC3KilaA4eMQy47TrWOgUBUBO1p1cJMbT1zw+sDgIRfgGO2Rx5iAh5EiVDgU/sryguVANaABafjxpbezbwGTqlA4M4LeVbCAAFvWS5KAtn86mOltI/Ad6Z3/jS5mOp
 uKoPABcQ
 E5V7Gp9Q+U4Bx26c6FLvzj38Nj485Ad0R4SwdCT+6PYNmZmQajjd2t4MLEh36yAQjMBDeJMD45U3yvX+EsRyd3BWavNE2N5RkCjwTIGZn3xXB403QJpcB9FLvukXjv9Fa16t/y0V7cszeBNmRqs2bryMOwN6+i7Ee0SdygkrAXoOAp9qSkvksYgXWoYhiZiVkFCRkY1rQnjqYfe0c+NiNcn+q/B1uEvRiaxj3ZUz+bOvfBpOWPQvoG145iaDuQF6YnRI4JOLxa0t7x62mrtZ8rA7c27ISKTSjE9sysn3Zb0XygVN3Rqdv7tiZw/uvQiVhYaeipjACgxbkfoFonzgfxmV+hHholAysw5QysNLB09spR0h8fvaIxrIlvpeICPF/+LV2kcn928Ve9Y6fxPfZ4D7OegiBYEoBAyhnvqHH9RnDtgkymlfRIhQm+hNE9uwNdpPmAeouzglhGI/KBaNNLpXN2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 20:10:08 +0100, Andreas Hindborg wrote:
> [PATCH v4] rust: alloc: add per-task memalloc scope abstractions

Applied, thanks!

  Branch: alloc-next
  Tree:   git@github.com:Rust-for-Linux/linux.git

[1/1] rust: alloc: add per-task memalloc scope abstractions
      commit: 3656958cc138

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.

