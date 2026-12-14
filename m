Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79FFA60A2608
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDVBX7zn
Received: by kanga.kvack.org (Postfix)
	id F038D6B05B2; Sun, 13 Dec 2026 20:16:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB4636B05B3; Sun, 13 Dec 2026 20:16:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA2D86B05B4; Sun, 13 Dec 2026 20:16:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 834066B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B6C6C1A021D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:48 +0000 (UTC)
X-FDA: 85540824096.27.CB21C4D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0C51620004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CDVBX7zn;
	spf=pass (imf13.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211007;
	b=rM+bMd2TxvlIEYh1jXL+VqeEVXnPbxrJCvmyjGZpMR9La7Dp64b7tCgdA2Nc4/HnFH+HvX
	UEYWJaQGf6VGwRaSbzODCQf1COpjx8XuLdesMzLPli/9AA1GE6J0ujxzmJ6Xs+CYrn1v40
	TeKcDoTGW9nGqYPnsGKmklUjBbWZl1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CZj6QAh2L2/LJRg8YWhRhxcJx7MpIvex1zx4dWoHcEs=;
	b=EaolZBu2duNRBkWW7qY7Mcey/YW0bD2Fg6Ol9KM835PtcQhGqIOHzXh4+9doMS2mAnBEh7
	2Fj7YFAAiuDOjnJmYkygQds0/HUlWa2/XG7iOrFaCH5TYllb+a7LbYTL2Y4tB4vZmNXasW
	rMmQG2JkPT9cERvz38XHgJrCIW/SouI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CDVBX7zn;
	spf=pass (imf13.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 929BE60CD9;
	Mon, 14 Dec 2026 01:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E091F0156A;
	Mon, 14 Dec 2026 01:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211006;
	bh=CZj6QAh2L2/LJRg8YWhRhxcJx7MpIvex1zx4dWoHcEs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CDVBX7zndYpU1Swz1gLJxMwJzv4U+RcWS13639fUqa3sPFPKdW2GS5P3kVfU09kpW
	 +fDCMdXLUhFn9yhivS0+3P1Q6+Lm3O3QtZmPepqfl1wIX+tC4ABFr+NpGd2hzvpKZ3
	 5PRzl5pCROvB+Ydo+763shseFpw1LLhejVxhpAnDGMQjTsUt4YUNVJcTeJ9/oB1g8J
	 re9hxc17f2ylcR7yfaVxBXDkAmpHtygqe1yoJy9EzX74d7jeq5s6YreygDnsnwh3g2
	 9kXJJfycFN+2NJWDNaMxY87U83Qw5LZZEAuGSDZ+DLY4ycvvEJta9mIehwsriU9LSR
	 rjXmeuJ5nCC3Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 08/18] liveupdate: Let file handlers retrieve into
 an existing file
From: Pasha Tatashin <tatashin@kernel.org>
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
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-9-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-9-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099443.2127881.4028783343218975948.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7612; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=GVTOpwg7+LaFYgqPNktmuHQtgM+SrQu3JK3+IINjjps=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N1n0HSnH2sXT0Mm0ov4GpumW871H1AS/KmJ
 onPJY2r/MCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdQAKCRC7dyhM23N6
 3nZTEACozf6xzyIcxDTBellS3zJQXZh8yK6niSTx1AWPJaN+q7avxuKOwGzLqp8pWoaYyQqEtdy
 FLsFZXSb3RaMg/ObeW8rbIx2lzyVxZsJST5mQOzotGIexwFgC0fHtSj0CJXlGFAdPCR3OSU4sy6
 8Z4CBW+DyRHFH/WOxyEsG0mJes7yUmiu562rPoIe0MPZ8jWbJ+Y+trm+u3faE4kDBUA4S7a232y
 1xRpn1IG4o7ClWilhrBpn5SmNK9lwV5ENfrgxa2gSLqaTCRa9Un5FGvN8fvXd7t3j0vd/AlAtbG
 Nb5KifzPVvAZZjJU3+mdVWhY0P4DSgCi9hHwqJRHUrHKMku6q6K0H3zFiHvcs9zotE9I5NW6EAn
 SfC6kSfS6IMaArHdmPT5UKpeCGqvF3XZtS7VvjO7sM6mYKE588n1eKqmyFOoL53ZTkcfj34fL7H
 bJwNoTsdnMNgQqd/dsXuK0jB3zrwMKGRIPXM+UdseUUldLZhW7zVyId926sUJors5/CW+ANm006
 qM3/4KRAhq2gjFYMpsLsjUqwHZcWurqe+3qVnoteCpg0GkDIZc3jBpJog5TcpsYeUATUgMvOtro
 x7ZsTQQS0wldxJjlEo+5TtqOf0LvPU2Y+2ne7zjRm9P2AIJBLKWniUPehw07iCjuz+IZMQtJA5E
 OpFjjdtiqMp6xXQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0C51620004
X-Rspam-User:
X-Stat-Signature: q4bwc569y6zkzjhcmgm3wy4mriums88c
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797211006-562373
X-HE-Meta: U2FsdGVkX18rIAWgqaFDyvkQNP8NICzb+pJI1eZFwqx26Nu+giOFElVop6FQznQhMpvKGDXA3YrpMC5//emucnGTPmW+cOT6+57Y6XG1qHd9dYWRR6Cpkn9h42GzM5CeynzgQEt41zkEaZSALbjgbe6meUGvk1GBC/3FaAqG2wmqkEwABKc0xSNcBf8NVJaeq9+oo16/UN56p1W2uXuONp79npHh0ZiuOVejvqti57epB9flZvaKOAwLY5QYzifw+kdhMl/RCV9CoTuUm10oDZ35A55ZWIE5tw7J+4x1Yp32XBgIsUErpdciNlhaDD8qGOLVQp3hZUC45RvJtB+DVY2ErvVD7cUzAXC3xZpXIdRZN7bXOakRscdnjLJQz50A0endFJhCbhEKqQguxcO4imjWUot2p30Qt4rn3tLLRUScODQQ04xTP0+o3/B3NhveLGpT4telQlGa3ouJZTZCqU/nE8q+v/XdgxbxFQXqMUbTVMK2tSm03wZ6uOWTaSzP7gg1Fhy+bXV0xgc8/5fC29t1Lk4NnbqoTyaknWPhQp7Q5hbae5IkWpMrRX0ZHSs+qTpjU7s6BWrE1nh4sPmhKT/5CyfFgbthnI59MbNin/65ad6W+H4apITwWyXIVMWNve1/r8T8keY49X7iBjAPFyJsAFb10upkysBQ9539Ep1GPwA7/e5nb9gZJBJHe0evAGO9AiidUUitATzrjH0EbbfV7MjU8djFzJIyZoSTAs6iyvWkpMrSogRZC6pJF+leDqPsR+RlBVQkE/FegYwnyr+r422TDN6ZgIsdHdtZLed12Mns7xLzct9FenWRamFkW1nxgfUGyID1kJMpxvu+UCF4ULHOi2gGPzC7RgvLsnh9tT298d502RxSJr+6GLwQhjTS9TUhJ08uWvXNy3LmvYXqa0JUWhMaRRvT+4xat+bbv9V4eD0AXWc3V+zc6mdANd1KIBIyePp1iNr5TTm
 KkxmgHxt
 gX5ixfFlmqacURVI/k2UKD1cr8MZqb9xnqwu7MJSNgYBuIrmT9aAQjiPs7Tw33+gRka9T37lWYs6Tsc5FV62xgmq22CNGWhUFc7b6f49p36cYwiPYY4mY2D4hBoZuiN8Qhtp3lxcUpQoqWcyFC7xEpLxSC4KqioPTlT1GmWuTpIEe1tPSUVdFO0BSNSC+9YeigOElXu4f6jgqDYKRzxvn+f1XTDoDPg1Hp7GNIt04x3IqjOWM3ieiGJy5VGR8F+CbOGXvLtjqlMYQZ+75N63vEruHSA6U7IYloW+R6s+vO4eSnqRPgVRVGX9xmC0aVKzif20igv0/fMmkHuVvh4KXu/r6hZpR+mKZ5tLGYTJ3QE+mGzgBkw3Rn+vDYW3AkAXygBUc4eRUPReOA0Q+8paBRch221jllmHOYyD/v3K8JZ0ZOt0wlCOhRVZWjua91jOgfS7LKniP7aI1tfFcI3hQweiR8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add liveupdate_claim_file() and liveupdate_unclaim_file(), which a file
> handler's .retrieve() callback can use to make LUO manage a file before
> restoring the preserved state into it.
> 
> LUO starts managing a retrieved file after .retrieve() returns it, and
> fails the retrieve if it already manages the file. That works for new
> files. The shmem file handler will restore tmpfs files into an existing
> file, though, and such a handler has to know that LUO accepts the file
> before it modifies it, not after the preserved state is consumed.
> Otherwise, it could restore into a file that is preserved in an outgoing
> session, or into a file that was already retrieved. Since preserve also
> makes LUO manage the file before calling the handler, claiming the file
> also keeps a concurrent preserve of the same file from racing with the
> retrieve.
> 
> If .retrieve() claimed the file it returns, LUO doesn't track it again.
> A callback that fails after claiming a file must unclaim it.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  include/linux/liveupdate.h   | 20 +++++++++++
>  kernel/liveupdate/luo_file.c | 67 ++++++++++++++++++++++++++++++++++--
>  2 files changed, 85 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
> index e4ad0bf78a5c..03ac06a2b24a 100644
> --- a/include/linux/liveupdate.h
> +++ b/include/linux/liveupdate.h
> @@ -79,6 +79,8 @@ struct liveupdate_arg_spec {
>   *                    to the handler's expected argument size with any trailing
>   *                    bytes beyond the user-supplied size zero-filled. Valid
>   *                    only for the duration of the callback.
> + * @claimed:          For .retrieve(): Set while the callback has claimed a file
> + *                    with liveupdate_claim_file(). Private to LUO.
>   *
>   * This structure bundles all parameters for the file operation callbacks.
>   * The 'data' and 'file' fields are used for both input and output.
> @@ -92,6 +94,7 @@ struct liveupdate_file_op_args {
>  	u64 serialized_data;
>  	void *private_data;
>  	const void *arg;
> +	bool claimed;

Let's rename this to file_tracked, see below.

>  };
>  
>  /**
> @@ -306,6 +309,12 @@ int liveupdate_get_file_incoming(struct liveupdate_session *s, u64 token,
>  int liveupdate_get_token_outgoing(struct liveupdate_session *s,
>  				  struct file *file, u64 *tokenp);
>  
> +/* For .retrieve() callbacks that restore into an existing file */
> +int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +			  struct file *file);
> +void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +			     struct file *file);
> +

These are global LUO functions, and their names don't make it clear that 
they are only for .retrieve() callbacks. Also, matching the internal 
luo_track_file()/luo_untrack_file() helpers from the previous patch is 
clearer (and avoids "unclaim"). How about:

int liveupdate_retrieve_track_file(struct liveupdate_file_op_args *args,
                   struct file *file);
void liveupdate_retrieve_untrack_file(struct liveupdate_file_op_args *args);

If liveupdate_retrieve_track_file() also sets args->file = get_file(file),
then:
- the handler doesn't have to set args->file separately or pass @file
  again when untracking,
- we can't accidentally track one file and return another in args->file,
- luo_retrieve_file() can safely clean up if a failing handler forgets to
  untrack.

>  #else /* CONFIG_LIVEUPDATE */
>  
>  static inline bool liveupdate_enabled(void)
> @@ -370,5 +379,16 @@ static inline int liveupdate_get_token_outgoing(struct liveupdate_session *s,
>  	return -EOPNOTSUPP;
>  }
>  
> +static inline int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +					struct file *file)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +					   struct file *file)
> +{
> +}
> +
>  #endif /* CONFIG_LIVEUPDATE */
>  #endif /* _LINUX_LIVEUPDATE_H */
> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index d51bd75723fa..82ec05c7d3ce 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -676,6 +676,9 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  	err = luo_file->fh->ops->retrieve(&args);
>  	kfree(args.arg);
>  	if (err) {
> +		/* A handler that fails must unclaim the file it claimed. */
> +		WARN_ON_ONCE(args.claimed);
> +
>  		/*
>  		 * Keep the error code for later use unless the handler marked
>  		 * the failure as retryable (e.g. invalid user argument before
> @@ -686,9 +689,14 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  		return err;
>  	}
>  
> -	err = luo_track_file(luo_file->fh, args.file);
> +	/* A file that the handler claimed is already tracked. */
> +	if (!args.claimed)
> +		err = luo_track_file(luo_file->fh, args.file);
>  	if (err) {
> -		/* A retrieved file is new, so it can't be tracked already. */
> +		/*
> +		 * A retrieved file that the handler didn't claim is new, so it
> +		 * can't be tracked already.
> +		 */
>  		WARN_ON_ONCE(err == -EBUSY);
>  
>  		/*
> @@ -1093,3 +1101,58 @@ int liveupdate_get_file_incoming(struct liveupdate_session *s, u64 token,
>  				 token, NULL, filep);
>  }
>  EXPORT_SYMBOL_GPL(liveupdate_get_file_incoming);
> +
> +/**
> + * liveupdate_claim_file - Claim the file that the preserved state is restored
> + *                         into.
> + * @args: The arguments of the .retrieve() callback.
> + * @file: The existing file that the callback restores the preserved state into.
> + *
> + * LUO starts managing the file that .retrieve() returns after the callback,
> + * and a file can only be managed once. A handler that restores the preserved
> + * state into an existing file, instead of a new one, must call this before
> + * modifying @file, so that a file that LUO already manages is rejected before
> + * the preserved state is consumed. For example, @file could be preserved in an
> + * outgoing session, or be another retrieved file.
> + *
> + * After a successful claim, the callback must either return @file in
> + * @args->file, or call liveupdate_unclaim_file() and fail.
> + *
> + * Context: Can only be called from a .retrieve() callback.
> + * Return: 0 on success, -EBUSY if LUO already manages @file, or another
> + *         negative errno on failure.
> + */
> +int liveupdate_claim_file(struct liveupdate_file_op_args *args,
> +			  struct file *file)
> +{
> +	int err;
> +
> +	if (WARN_ON_ONCE(args->claimed))
If we set args->file, here we can also add:
	if (WARN_ON_ONCE(!file || args->file || args->file_tracked))
> +		return -EINVAL;
> +
> +	err = luo_track_file(args->handler, file);
> +	if (err)
> +		return err;
> +

args->file = get_file(file);

> +	args->claimed = true;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(liveupdate_claim_file);
> +
> +/**
> + * liveupdate_unclaim_file - Undo liveupdate_claim_file().
> + * @args: The arguments of the .retrieve() callback.
> + * @file: The file that was claimed.
> + *
> + * Context: Can only be called from a .retrieve() callback.
> + */
> +void liveupdate_unclaim_file(struct liveupdate_file_op_args *args,
> +			     struct file *file)
> +{
> +	if (WARN_ON_ONCE(!args->claimed))
> +		return;
> +
> +	luo_untrack_file(args->handler, file);

args->file = NULL;

-- 
Pasha


