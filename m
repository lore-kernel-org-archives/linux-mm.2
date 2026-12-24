Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED564606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIFnIY7c
Received: by kanga.kvack.org (Postfix)
	id 45D716B05BD; Thu, 24 Dec 2026 07:15:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 435766B05BE; Thu, 24 Dec 2026 07:15:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 323DB6B05BF; Thu, 24 Dec 2026 07:15:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F5826B05BD
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:44 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6BF50140C59
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:44 +0000 (UTC)
X-FDA: 85578772608.30.4340F52
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C11F140019
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:42 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KIFnIY7c;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114542;
	b=lBUtSp6Uw7n7pJ1weVt6W8Cy0hvCIPYeU9QsgS8yQmlAxyTZ2Y1UZs0xFDnley0D0LV+Du
	vrZgfyjEDR1EbzaVhF/c6snczHa5Z/R08lcvYbftGN94OAv7mJx9IU+SPsTqbl/PINfd78
	YgYHnk6OfoJ68h179ll8jJyyxQz0GzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HML0CLlTN32TBvCTe75UFt2WS1+KDepYdOu+zwfF1/g=;
	b=qnpLe+Nlp7hDjMZC0MSiYZm/XqP33lrNGixqE7dGQnY3DIFaWFMf4GuLyMUtIvCu7a6zru
	M5LnY/IWgX6dK9IHsYP9W8JkRCmhLVzcXMv2eQHfRbR2LwUCg2y9KRy2DYG5PbxNObMLxV
	V7pJhYMRskT7b1shrTMsDT6gJ+SxMy8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KIFnIY7c;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50FDF60F96;
	Thu, 24 Dec 2026 12:15:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD20A1F000D9;
	Thu, 24 Dec 2026 12:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114542;
	bh=HML0CLlTN32TBvCTe75UFt2WS1+KDepYdOu+zwfF1/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KIFnIY7c911NXwIcFe+4w/Bj4wkoxLIUpW5uFtfqhLuDLVy65sfa2ZRsCgDj+Rr7Z
	 R5Z8x1PkFirBfkez/1h0Gjp8VfZhmt8/ed8E7dCZfAqwxYpGNgrZAPj/9U4cfGv+Fu
	 wWrslnWVB7Gx6tFEU4MvX5S4mhvhH0H0zQhsHeqe/E4sAUcBoBSyM0zSl/Fwwf8U/w
	 WK9fh2ZWjrMqdAXfg9fTZYnfw0k+06ZslqCgN13cWH8/PEM91se9mVNPLuG6tK9XNX
	 tNKum7+cb5L4p/U3Ql1yyCt97vMk8YznxEvOXqiizcFu02MeLegAfkG0Kwyp6HA7wP
	 /t1gXWqHuANjQ==
Date: Thu, 24 Dec 2026 14:15:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay0M5s-LZdaBjXSP@kernel.org>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C11F140019
X-Rspam-User:
X-Stat-Signature: ntkcc9k14z6ubankwyodo1yt31drqdue
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798114542-607418
X-HE-Meta: U2FsdGVkX1/bf34uxkQmio2jB/nkJnKWxc3PeOVqDdXVsrZD6GIM+Vj8vZqDFXqBwmUb92vcSaYR8uDjG0imEFE0Fq2f7pmJfoYchOIJKi130uqg8DfsUPsqIPdnAYMZCNF/scmZKK6aq3RLCmExuYqrKF6K3x/i6Z2z8Ys7LVYRMekAHK9hGYQU8ibWdytrvDlqLpoT0Vu1BlBjXOAn+zu4hUEOBYxK4YOwcXWQ7vBv7xBTkQwVSrw7Gcby6sqNPHk1aXOeMVThr8Wmk6PqtIVheBrS35UlFQjXGE1yGEYqgipeBvwrLxpBE7z1b9qzkxjTkfIZzv9oD6e4/+bZ9dxjNyZSN6l1MVIHdCb/RsgkeG8GZSdduzq3KdP8RIP1ufTS5+mjdxaKG3oHGlcdQytg1cf+j+6FiIeV5Okc+CSh5W+eNPDouYcCvz2Uv15g3L4KVIT5Jzde2H81MVXx39SFml2TsHWyXHal+sjoGvDCRUSxvCVqYLEvST146tsALXwwWnOcRo4VR9vB+BxY6UKXA9hWiBe9qolibowMfdgTAb2k2k1F+VXxg6JpguMkVchwcmdqIBYvMc6qx4pRvNd6x96I/s1+JbqmSJwxuwm6DU4mMFvY1SOlejLzD5xUwQTiaoem084NcOuJlzHjHOVv2FlZEqYVebtM+umqMPNYR39spLXH6npftSK/XQSg/bpNLSqxmlQsQYqZnNhdZV0HBSrwcu8f09p+5raISCMCHQ4t9iuChSn5SFuw+H7lUjiHG5bTzPsDnGJb1SHHo5kI2pFR9yXMdoHJDwONwpg4Cr2t8cq/DNCmtwdy6A2U7LSMRHH8RzeSjTiG1r32eAqnOsNEChIQXDV5ZFh8lk22bmObhNkCkEfq70bLJL+PNvNCfpFY9qwNVGLQ8/TCHZ8FRAeQfJid6QPw3URzoFhE81uFwL51dgOiuviX0YLnj3xG5zkZR6Owq9TlFiz
 za0APbk5
 qVa73boNHpEWz0wqAHgsfPv0IRdd/XSLBtLY6g4885u9W4aZ+xc6WgVpW0K1EmkxLvcFVChVylJ7IX6mm3yZvfvcgu4Ps+8RDarxY/7jUjRdO1LD8VtAGHXeYnGHdVZHNwcJV0CEh91bjL+rkTSNADgd6KmXSWQwuOhnaFywX77NI6RpG7OQFEhGpQedDbr0HcWVFfrxjZTtIlQf7fBph2apMKuwVTSXcQHTkdI24RYArqy22B+87HIBa4poGzMXsQ+EMasFAj+Sqqo/uKFesXQh9UQYOxw9JZte/V9PGHnhHNTdpzVcDzG4V12jqTkpe2AssTQp5YlNy9QUvjC0rkh8EKqGg9Au8D1VCZWGl4En2Q/VyPd8eKZbO8uXwrPmwIKH3u+ymJ5m9Wq3SL0bVFWZMMsIHjFViNeKlEjtanb8DgStzcfR0X01tCxiHSdt4AeowuJ/gtFAHEfnev2SQ7YmiDYtXuwFkXwnB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Sun, Dec 20, 2026 at 01:41:19PM -0800, Chris Down wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> Expose the incoming deserialisation state as
> /sys/kernel/liveupdate/incoming/state, so a collector can stop the
> rollout on state=failed.
> 
> LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
> its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
> an attribute group, so that the next patch can add directories below it.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/luo_core.c                  |  2 +
>  kernel/liveupdate/luo_internal.h              | 24 +++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
>  7 files changed, 123 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
> 
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..964261c55975 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -77,6 +77,30 @@ struct luo_session {
>  
>  extern struct rw_semaphore luo_register_rwlock;
>  
> +/**
> + * enum luo_incoming_state - Deserialization state of incoming sessions
> + * @LUO_INCOMING_NONE: No incoming sessions.
> + * @LUO_INCOMING_PENDING: Deserialization has not finished.
> + * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
> + * @LUO_INCOMING_FAILED: Deserialization failed.
> + */
> +enum luo_incoming_state {
> +	LUO_INCOMING_NONE,
> +	LUO_INCOMING_PENDING,
> +	LUO_INCOMING_DESERIALIZED,
> +	LUO_INCOMING_FAILED,
> +};
> +
> +/**
> + * struct luo_incoming_stats - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming_stats {
> +	enum luo_incoming_state state;
> +};

Nit: in this patch the struct name reads a bit off :)
And even after the next patch actually adds stats, it's still somewhat
misleading because it mixes state and stats.

> +
> +extern struct luo_incoming_stats luo_incoming_stats;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;

-- 
Sincerely yours,
Mike.

