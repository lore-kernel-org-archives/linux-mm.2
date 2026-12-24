Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8DC0606A339
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUDgtN1C
Received: by kanga.kvack.org (Postfix)
	id 9769D6B00EF; Thu, 24 Dec 2026 06:46:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 926F76B05B0; Thu, 24 Dec 2026 06:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83D486B05B2; Thu, 24 Dec 2026 06:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 178166B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:46:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 728FBC0BB3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:11 +0000 (UTC)
X-FDA: 85578698142.04.6DB471F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A6F11C0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IUDgtN1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798112769;
	b=8N339V6Q6YQxYVMLa/uZQDzooaJGXxZfEvGNBljvC18uUOpcMiExIsfb3XAKxgk/PZNc9o
	a5v/Un6kFnSSnUHyEO12Us8IxEYxXyAi1NzV/3nxrhuGEKX3bTtl6okrg4MPfoCCjKOvT2
	dNClHvARHLWolNrvuWyw4lGc3ukPsZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798112769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MJ5JxfJCYjAfxxj0i+jneRjcUKWDwwwdi28Q7kaffwI=;
	b=6Wj4cZJbeZRT33+rCOe7LcnfBevANue6OpsYVep8GttOEdTDbOyHdsmjBPCZvIKi4WYigj
	v5fMOW++2rwypkVwSnPRBzXWTsilv5HgwG1M+xFTOVgs9WzadjAF3Nb8Y7DKqJY07fB8MB
	UWGQIL98z+Pws+MwSmsJGD4CJ1jg+tA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IUDgtN1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7583A40829;
	Thu, 24 Dec 2026 11:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5242F1F000D9;
	Thu, 24 Dec 2026 11:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112768;
	bh=MJ5JxfJCYjAfxxj0i+jneRjcUKWDwwwdi28Q7kaffwI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IUDgtN1CZ0TmLzDnfu9t68hj69uS2Mm0KHW7SDLY/96SdUMpvO0S5otlTELHhC3+k
	 MU1BR602hfGHDiA0JWuQ95jcUYwmY41Pwy33ypaAp8RiFVhbRIaFSlawRe9d1gkhER
	 lSqprnOvLSpEsnJwayNKKg3wqz5uIvyq4NyAM3EzuY+C5HaDQblRpkRj9OOSf1+nHp
	 6OWX72UXTaZKjBWvm2jB5LKggSwikPeQRZ0ongIpNWXgKlBZwrsamsjuXLUzsdj53A
	 MUFv7mFxmw0VF6f3qGmzOFmZ8kBMUQRgAhJnoQ7BGc4R2pgN4nfkGNGgQPtE/faiF8
	 0YlpDX2NRcWMg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 02/18] liveupdate: Pass user argument to file
 preserve and retrieve
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-3-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-3-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.2266192447971508274.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: ec3ug1w39f9nsdbf78nzpupshebhhaoy
X-Rspamd-Queue-Id: A6F11C0004
X-HE-Tag: 1798112769-140282
X-HE-Meta: U2FsdGVkX19C35gIm7SCG4mPMeE4Vue8UfJy2tGIzfNG+lq9H3ZJ9lhxM825C0GMhCUPnYaS5Ej2duJWj0VRsSha0x9Xzra1mBGO1EQ4suA2gwja3GjXGQFkY1RaZ8cwomfKn1ILMxdkm6CLnv1kOUiF2yTyGvq4hyZxNiIuI+4r3qwaTu/XCazLODEYlbyaeXQmFoHcHNXmYjeanNqdGbwYTR/dQIjE9RM/t6LeQdxc6VQoIE3/2PwuSVbLM5n2dlbu8mKO0pygOH1wbwtJfMxZf6ROQmK+8lyns5OSFg1DpVJiillKQYb+mxErmY8RzT7zGu6K7/By1OFTX373ZpDaObV/5Oh6MELaDqn+EdVSIb32zxCjoZTEIMHJIbVmAr7OgS8GYfKY30EGH1qMNa3eCnpQF25Yw3CUPLo6BtfFNHebAoaUlyu6F3n0l0Axs6i2OkGMqabiFAA8kWpZH/ZwTxDQssxuKAgGJMeK3eji9PQH+ZF+gNfTwuLFN/ckxlZ6QgMAaJfPuaOk/6yhY30mJwskUuuuWhFuDxUx0MAoBkicyeme92gCn4joVkhVu8JfyDuuqIKuHSzO+VKMGGnw3NY4cBEwlSEWL/DlefpfJA/JajjKVZPYZG5CYije9X+IKwlQsp1+6XqL6WQMr/Il9WgpHa/eoo/d71kbHwn0o5HHk632Q/2us9T4+PZL31+G8+xN6UIYyBhJbkqDwjPGhmD0U7rMEdEVmoTqVDR3HiLD2GMUEn8y/C8olPVBlj68lv+yptTHPkgNZt6BmLYNsIpsL8mcmf9ftMTEclMuGX/A3vS3+x63Uguuf8zFiWRbkbSIHAt679P5/PpQAST7JRd0VLMysNRsQ5IyqIMedc/7B0aEEw22ylNgVvFFNrladlOznlQSUhZIntNpkxfKkqspZ7REhbiM6DNQBgEEnh9vHaBHuhPKVvpfY1OEYciq+LfJclD2ugIVmg3
 ih4TUMbj
 uDm9N+3wahmAbg1hel6geDicyaP1RfJL2z68a9A7hgHJ23h3R1etEF50xTU/uNUDN9fFjPFv1mTEjEqIt+UqLO2z0vZwn6FM75I7W8u2/n/+gtg/CNqnd5rhyLWQDJxC8YY47Apd0qi3upHZKHE++y++H9H3IzcRw5E0S/NKaqV/MggxiA4g90/gO8WWskP6hpiWlnH0OxIXUy9fqgUdqnS5+0L/s/+t9dyYs1c2U/Xg1SS8NyorTKGz7sjIXbh6msotI/h8nwShRrg0z5+gNTnnCPwQPD/GbAoirPpMkDE/y+MO9u1btHM+J8sf8BsEGDigYJflrfsDeP7mgn7PPzxRDzC9ZWL0rAcmotdBbkXNTHhv4F8kxqKoFD9abHPPrTHgnUJMzmechuB7Uf7AXj0R6slUZqHtMdL8FrT4mq9/P/GR+Bcqw3Ynkb67zwBaaWu6KNRIzg7+1BsIsOlY56xHQ+63/RpWrAZxoJo3/SqPBOHbf0U9OKp90HacU7fm79YtBvhY0/RheCbvehYyx9hIp75eCrg7zramqPJFbEMjNIIA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Allow userspace to pass a file-handler-specific argument structure when
> preserving or retrieving an FD via LUO. File handlers may need
> additional context during preservation or retrieval, such as the file to
> restore into on retrieve, or other handler-specific parameters, without
> introducing separate ioctls for each file type. Whether the argument is
> required, optional, or unused is defined by the file handler.
> 
> Extend struct liveupdate_session_preserve_fd and
> struct liveupdate_session_retrieve_fd with a 64-bit arg field pointing
> to a handler-defined argument structure that begins with a 32-bit size
> field. Because IOCTL_OP validates a minimum size up to the token field,
> existing callers passing the 16-byte struct remain compatible and have
> arg zero-filled by copy_struct_from_user().
> 
> Add parg and rarg (struct liveupdate_arg_spec) to
> struct liveupdate_file_ops, initialized via LIVEUPDATE_ARG(_struct,
> _min_last), which records the full struct size and minimum required size
> while enforcing at compile time that handler argument structures begin
> with a 32-bit size field. When arg is non-zero, LUO validates the
> minimum size and copies the user argument via copy_struct_from_user() up
> to the handler's expected size and passes the kernel copy in
> struct liveupdate_file_op_args, or returns -EOPNOTSUPP if the handler
> does not accept an argument.
> 
> The argument only applies to the retrieve that restores the file.
> Retrieving a token that was already retrieved returns the existing file,
> so fail with -EBUSY if a non-zero argument is passed then, instead of
> silently ignoring it.
> 
> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> ---
>  include/linux/liveupdate.h       | 44 +++++++++++++++++++
>  include/uapi/linux/liveupdate.h  | 14 +++++++
>  kernel/liveupdate/luo_file.c     | 72 ++++++++++++++++++++++++++++++--
>  kernel/liveupdate/luo_internal.h |  5 ++-
>  kernel/liveupdate/luo_session.c  |  6 ++-
>  5 files changed, 133 insertions(+), 8 deletions(-)
>
> diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
> index 6051abc0612ce..7543f5d648d3d 100644
> --- a/include/linux/liveupdate.h
> +++ b/include/linux/liveupdate.h
> @@ -22,6 +22,36 @@ struct liveupdate_flb;
>  struct liveupdate_session;
>  struct file;
>  
> +/**
> + * struct liveupdate_arg_spec - Specification of a file handler user argument.
> + * @size:     Full size of the argument structure in the current kernel.
> + * @min_size: Minimum valid user-supplied size (offsetofend of the last
> + *            required field).
> + */
> +struct liveupdate_arg_spec {
> +	size_t size;
> +	size_t min_size;
> +};
> +
> +/**
> + * LIVEUPDATE_ARG - Validated specification of a file handler argument struct.
> + * @_struct:   The argument structure type.
> + * @_min_last: The last required member in @_struct.
> + *
> + * All file handler argument structures passed via
> + * &liveupdate_session_preserve_fd.arg or &liveupdate_session_retrieve_fd.arg
> + * must begin with a 32-bit @size field so they can be extended compatibly.
> + * Use this macro to initialize &liveupdate_file_ops.parg and
> + * &liveupdate_file_ops.rarg.
> + */
> +#define LIVEUPDATE_ARG(_struct, _min_last)				\
> +	{								\
> +		.size = sizeof(_struct) +				\
> +			BUILD_BUG_ON_ZERO(offsetof(_struct, size) != 0) + \
> +			BUILD_BUG_ON_ZERO(sizeof_field(_struct, size) != sizeof(u32)), \

Nit: maybe we should just declare liveupdate_arg_spec fields as u32?

-- 
Sincerely yours,
Mike.


