Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD800606A334
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 12:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y/fntSpv
Received: by kanga.kvack.org (Postfix)
	id 660646B00EF; Sun, 20 Dec 2026 07:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 611356B05B0; Sun, 20 Dec 2026 07:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 527CD6B05B1; Sun, 20 Dec 2026 07:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5CE26B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 07:08:32 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CD28B141134
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:08:30 +0000 (UTC)
X-FDA: 85564239180.22.694BEBB
Received: from mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	by imf19.hostedemail.com (Postfix) with ESMTP id AE40A1A0017
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:08:28 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Y/fntSpv";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of igor.korotin@linux.dev designates 95.215.58.21 as permitted sender) smtp.mailfrom=igor.korotin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797768509;
	b=RrhSnB1sQhjATU3sCC1aWJRJwj8QZfL/+R5YhAO+8eKa8A/0pgBck2MrLmHyOhl3rziluk
	C02hjeVmx9HB7A7BHsOGqeB6wVsXZGqjfJ63l8uFPD6rPLAtztTUncTzvWojkHnqhGOl4H
	FazsccH5yXOvfHWiCdVP8duFAVdKBp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797768509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
	b=Xst/FzA8F5XF+oBO38i+hy6XQknkBqhHD/Hm26GfD9pAbDSoVIz7pOi/eBdOWJxqFZve3V
	z7X4o3aM5ijoWTNeouuudcT37eHgty+OiYQ520NRLLIM/WPOcu710BdadvrcQLkLizve3L
	MdgrcwDRkLp1ng6vQ/Lv9Unh/8Ub5HE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Y/fntSpv";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of igor.korotin@linux.dev designates 95.215.58.21 as permitted sender) smtp.mailfrom=igor.korotin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768506; v=1; x=1798373306;
 b=Y/fntSpviE0G2npEvkz6IvgLcI0EW3XIpr5ek2n2Y3tXqNowECkVIjTMjjUeUrFmDZbOCLaP
 ZvpNXVaVwdDF1PzbrKuyd1uv7eyOS8t9z4gLet6is+YhOT6+2Uxwvtb51F+hyuzkHX4uiVWEgps
 KjbX4Tv63ZrRKAFTa6PYOiPI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 16292085af560b36;
	Sun, 20 Dec 2026 12:08:26 +0000
X-Mizu-Trace-ID: 16292085af560b36
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Liam R. Howlett <liam@infradead.org>,
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Christian Brauner <brauner@kernel.org>, Rafael J. Wysocki <rafael@kernel.org>,
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>,
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof Wilczyński <kwilczynski@kernel.org>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellström <thomas.hellstrom@linux.intel.com>,
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian König <christian.koenig@amd.com>, Dave Jiang <dave.jiang@intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed <saeedm@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Markus Probst <markus.probst@posteo.de>
Cc: Philipp Stanner <phasta@kernel.org>, Oliver Mangold <oliver.mangold@pm.me>,
 Uwe Kleine-König <ukleinek@kernel.org>,
 Benoît du Garreau <benoit@dugarreau.fr>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, driver-core@lists.linux.dev,
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-serial@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>
Subject: Re: [PATCH v24 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
In-Reply-To: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
Message-ID: <1797768503027.bb394381555b4b47b1a5e480fb8a908f@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:08:26 +0000
X-Stat-Signature: yzj46ircy7tj1m9sdpxyaq33hwm94sey
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AE40A1A0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797768508-970951
X-HE-Meta: U2FsdGVkX18cYJLghyNRggPlbLQtvG8bXqkLEqkhICULdEfER+Bkc2/88/K9tS2ZIP3FvAFZ65LGSpfdJD0/amiBKikfO8A768cikJyN8lMJx9PR+Td8jGgfsXBc8FznpNR/h8cIx48wcvh0QrD4JJvILzNl5eaKeC7Kuyg2MmB7pudedKrZ7qoLV+tO1ursWhwFXuPWZ6+Za1Wt2txzwEvRtzHou8r4SmLSj9qJlOo/eLv3zRLLmKND1eqwLOWq2Vm9TDxG4PFGjZqdCvymTaiNgWxO76RtmTZj4zom1rlWqTtTsnxRTCjQ+S6tpWL/16EJDueWP9AQLccvcA99JwUAja1BQgbN1mQrafHk/o52iIsO0jau4mlct174F1c+OTL5BEJvbOf+44bqvK+744sIXYi2aXq8+S/lUD+uKsdTRt1h72ruoHeb7ZQFUmY9pfXjOLzJVP+GAgJPh5AzC0GRY4Tpc+b3v39cCUHsh/pRiMgAQvh2rhJilV8S3QB2RbJvx4Zmf3arpbkz+d3GvYOixCNsjef8xu2R9FF/wlO1pX5g2O6rDSu5b1DkHYWcAlk27ZjM5QHmvCemAKxfnO/QqJmFif/xclfPAKQjHibvGQ9gAhAbS9SU3sQPgtlgA/Pg12ICpzfDnqI1qi7vf2p8ccJ/bANp0vDlAYkdmR/HvHGa2as+7XPz0K06GRtZsRLAmvHBXqWmHfnzTQb73bg6J5f+VIUdTFZEnbUm32EgbTj0WSlhc8XtBNQYF8zW395pIDxDpjZCLaRQO4FFICE/Ta44S3EO6LPHtUsbjVFLdDiKucXdgQBxoJV6kosCWztoNWC1JGOfAPlLt/ErOTRjE8kIdKG7VVuKvLoTOvQC4iz4fqnqZKOH6ZL3GRiDdRVih3SeyTR/iMvO6uIuV3jsKkUFYN/qojznORpggnlncv2AL/GkHAGTPNi78aOWS9WV7dgRkR5kKJV6e1l
 SVRB0TQG
 d0b9RQ7zXH7RuxkrgU83UlFTVYzMN4kvgLC/4Br/0KDiyRLJPBvgVg7SREsNZvQda/DZXHjj3FCPk7wOXoueuONnDJsjDPXWkBIzZgPuQ3USjJFuPdy+6BglYyulAXpTv968dE96ud9JUamdjeaRg1IMaruTxZw/xmD0CfONLb9qzIwr490D4eWMWa4wvKYOpUZQgp0CONW+MSIuZjKsYSKi++lDZFMwB6Q+EAQYcPzcA3Wo8fbaKaOVxMx2uO2P7Ik4RZCdNjEx18TppbHfR1LBOjHXQ7823/E0GmghFbStjfAYwzyH/3sDoNX4JHuC9CTX7D9bjyRwm14vX6v0u06gHPmXeU400sx0GzUOZ2r43gD4pBKzTsk5zcEtnmp2iJxgXuGjU+tY/FemyfOiKQkDA3+h9/9vOgZpw1W5LL+4mL9bf8q0aiqr423oCms4YHo6zRMT7mMNt7pi00PIxMHKRcHLlkWUyoq5QdePFv9tmaBNmAAsa8fzyqZ0U+2CUg72/Kit21rSu2ChW9wzCoC8VaxXSbMpOTidwXxIgnFGWmEo9V9DlJPW8ks3e8RiPm90HE013ZpfYJfcmZUAIEC7HSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For i2c:

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor

