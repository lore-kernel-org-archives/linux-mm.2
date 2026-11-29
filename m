Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C9EE606A324
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRkT6MqM
Received: by kanga.kvack.org (Postfix)
	id 6F09B6B05B1; Sat, 28 Nov 2026 20:00:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A0CF6B05B3; Sat, 28 Nov 2026 20:00:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B6B96B05B4; Sat, 28 Nov 2026 20:00:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 36BCC6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:28 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B1C19A07B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:00:27 +0000 (UTC)
X-FDA: 85486350894.17.710E859
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1AF4C1A001A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:00:25 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kRkT6MqM;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795914026;
	b=lLY/QeqmaIkbJR58Qx703+RqQGZgAbnu3Ug1erNedJaYx8JSxMeIH8jrzgCAwZmCSdy55y
	VMMWMdPblXxpPXc0IRV9Ta1p9yOb0KeN3H4ntnDAfDh7GIdzTV9VKEqkr+2wLp7yEcZQ1m
	ngrNR7OcT+CNQdYpn1kSq6z5pzJWUmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795914026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DKBw8/V0uC/+08GpuGlqZH299L0WfaougQEqBFe3imA=;
	b=TNYoW7TqFpgtHhNfSPm2Z0Bag1E/CsLswsa0hBSYA197U2gmjeYhdK+r8PJ6bNrqaYEF/7
	CjkXi7M8B8edv/rD1rdX2HZ2GKgDFxS2b+7NCDTS2cFw2yCtQmAA8u3ApGjXM9kxfv3r9K
	f2VOgGCVweDFebDchcbuMpIQ4S9ZgGU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kRkT6MqM;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E6D2344089;
	Sun, 29 Nov 2026 01:00:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1B2881F000C1;
	Sun, 29 Nov 2026 01:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795914024;
	bh=DKBw8/V0uC/+08GpuGlqZH299L0WfaougQEqBFe3imA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kRkT6MqMyItaT3c8uBvIMnY43xDKBTWzFvVHReOSGxiVd2o9rXZbC87nnI+aI+Se4
	 dCWSjlpeubQr3UvotPyTM0/jkrewFDrllEgH0xL1bFx9TSdvSZKsqUoO6YDnFPjRBC
	 cR/2dOy3eLC6VTuzLajWd8i9NSIaQOIjyW83c+hDmbhij2bXujR8ItSDr7vZp9gCbq
	 i/Ta5h9mxsny/DX7AkpIRV/Y4AZVMmGO2BdpK/qk2I07TUUkNhuKvr8bhF8zPn6PQT
	 fyF7bjWC7gjzrdc1TZw494gsOcqEhZlJwTI66xkNXTjBAOF5XwK1zxo/ciWrjLTGsw
	 FhfKdKfDhs1gw==
Date: Sun, 29 Nov 2026 03:00:20 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 08/29] mount: Support MOVE_MOUNT_CLONE with
 MOVE_MOUNT_T_MNTNS
Message-ID: <awt5JEL2vMpllhcj@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-9-jarkko@kernel.org>
 <sashiko-outbox-239193@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239193@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1AF4C1A001A
X-Rspam-User:
X-Stat-Signature: pseytiekw9ee64md8a6qsa737fjq65d1
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795914025-654103
X-HE-Meta: U2FsdGVkX18bwKF57tgO3zLZaA7+1ouh7iQG3Tmchqw4GGGBa2/E/XbXfpbENRuvVYUISXl/Qy8urddZ3kPS5tvFsMAYiiDYS8iU/pLDxacaC3htwefP79lPrOC/Qr7b7rLlAIWeqNFs8I7ea+VUG/rZhyyFF7JmFkP8elnEwdKvVxZ/Wat1NhYbw905bXm0bMsbJ7gLnKP10SE7yFjRvRnP6mDiWs/iN13bFYcbjnJoMQwox5VHy89Aor40RJjtmpEVpXM2T7+D3kyz2MS+DeawxEvpP4wZxZEykvnQBP2G7pLgQ+rWwEFJW+u055S8cqwfvTerfjYbfVDaAyqR+yAAlfU1kSUyr5kXinwabOe0qCjXVRMYgUk4fpqmSxo0PVMefa6hc7Kt5BbbiXElD6moo2FJBf2JkmA2+dhQ2zBxHFTjKl8PnfLlWWpMbwsCGAhhTYhTucmQwOAU4qFbGbXJe0HSKvb+7O7nyMn+wUTWL6hMT3OJ/Xf45BOI87+Of+1D7yJ72PVBlcNYKMB6XZ5/aFmw0qIs/XCtHDZn85LEy6vMlZbeAp/26l8bb3q9QkJsyE456npeovYRFRtTuzlNep4vuQOplytLPkgyb+EaMSbtYgH1lJuh19f38gJ+GbGZ74MDHGHhsbgOEzEZhhbckoKy41rQ4DiTzwcuoaI6yNYJktclqFmkOZFec50GHzy/afK4YLgkgcCURDPmM3uZYnYMuWD5m0QTE5awjcZJOrUz/AO8pv4Ho3kDQVsfsn+GNseeskLgXmr1vY3niL6TMrVjwxSNuLpbToUfxBq702b/tPqiIXZNkXAl5p2QomBGej5bI96H2e4gu956TyAVhjWpC7gtXlb/eoWU/ufK0YTFTibelTLq6hIxOMdZmmvgz6A8ViGhDNAzUraEJMuALd8qbiTHJioObS9G3k/eVRR1+qgNxfgfD4EtTkhiUBCubt3xoQWHR79PVzo
 ntHu3FKj
 Q4KalqjLYTYLXtW36doFz0USEU4KSCtpwKdhPJj3Z4I5GtHPDw1LGUESIPjVrBlLeNsFzEIv1ajds0JLlcn7Y1CAwQHHflvJa26nUAXHIRCo50Sg1yEkGZW8umec2bEUFyqehPVOcKGx4E9QkbApN3zVcNrco0gzWlrwQdRaQcNY5KY0RLcfens/F3BuaY9vFo8wP2UiotjL2CV758y9qfo3tMpRe9iwwJm7Ca8hDFhe4nIJSA+07Z1F+8fA11DsvvU/wFA2XdEl10AIGwM1+YyGoFhDwmvQ6ZV9w5YL07v5kggJSTOWivXIpLLoyIo15bnsamRI86+Tk46a3A7B7pkp39G6ftMYtpFWIhhdR3+3qEpkcYLm0adIPphOX/ae4isLUhMOkOTdDrMbx9fQUcDCjyWKYRstohR0vPjjcCt649t6n8deELb6gfOWLob4l5p70C/prO0gfoW9O3jwRb205ddkFNZLGsB51dkn36kVR5laOId+YybD+9mUO3U9nSheKg8154WMYPSoRTj1Wxi7HvwoydVGUr9zhB9eUIu6pgzxgkSBb/wkMOsqXMjZhXBG2yO/9JWwP5KlkmNg/MzCAGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:28:09AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mount: missing CL_LOCK_SOURCE in do_move_mount() cross-userns
>   clone

I.e., should be:

diff --git a/fs/namespace.c b/fs/namespace.c
index 3308dbbe239a..7aae29833bff 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -3852,9 +3852,11 @@ static int do_move_mount(const struct path *old_path,
                            (old->mnt.mnt_sb->s_flags & SB_NOUSER))
                                return -EINVAL;
                        src_user_ns = old->mnt_ns->user_ns;
-                       copy_flags = (target_mnt_ns->user_ns != src_user_ns) ?
-                                    (CL_SLAVE | CL_COPY_UNBINDABLE) :
-                                    CL_COPY_MNT_NS_FILE;
+                       if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
+                               copy_flags = CL_SLAVE | CL_COPY_UNBINDABLE |
+                                            CL_LOCK_SOURCE;
+                       else
+                               copy_flags = CL_COPY_MNT_NS_FILE;
                        cloned = __do_loopback(old_path, true, copy_flags);
                        if (IS_ERR(cloned))
                                return PTR_ERR(cloned);

Br, Jarkko

