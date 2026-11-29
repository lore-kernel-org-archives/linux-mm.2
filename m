Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E3CE606A326
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXGiQCeV
Received: by kanga.kvack.org (Postfix)
	id 2CA476B05B1; Sat, 28 Nov 2026 20:15:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A0E16B05B2; Sat, 28 Nov 2026 20:15:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DF616B05B3; Sat, 28 Nov 2026 20:15:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C7FF6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 782711607BD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:15:02 +0000 (UTC)
X-FDA: 85486387644.25.2FD3CD1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id D3B5020003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:15:00 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EXGiQCeV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795914900;
	b=RMAY4PQa3xUS4/QePFjXSEZfZ+cLPR85Dv2LkX6JfrPyhEoFnE/aro6wmkGaO/y4x0K5YC
	YmKUV6HPvcKYV07sxM6GtKInkxSucusQ6HYwgD30P7oqQbSSRavACqj+v5eQAar41gQhNT
	maq7VlC9x1QlSq2TFWcxJeJFHM75sKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795914900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pbElbA1p1LidNbg5WvykTdeRF5poQjH/Ylep92+i628=;
	b=myvWWnIhQf5b3OyshiQJlKlJwGq8SWtCcdoc33tfwpXtW7hODIiO8LODOehwna8ojM9vAu
	8/N9Pxfwm9QPc31+NK5TW+U2B+7VkWHCneDevZFa4AsC+1BZRPlffxqNTUAEdUTSDEX8Nq
	3XgYRVeIY0raenOFFRnt22hn+xy69ao=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EXGiQCeV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8EAD960D87;
	Sun, 29 Nov 2026 01:14:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 88B5C1F0089A;
	Sun, 29 Nov 2026 01:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795914899;
	bh=pbElbA1p1LidNbg5WvykTdeRF5poQjH/Ylep92+i628=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EXGiQCeVnYpmwktbF5SktjIGffej4WcTRO1z6J9EVy3BnmmGIV10P484pcEUz2Nxn
	 tlUVQNbsjDZdHZ4EzhywXlruuXR9vjRmTCWtK3m8kPbTEzgbGw5UfZY6XOFAgDbH0N
	 v6C560SHn4oHBqmBETKFchVJiut0qhc8QNPh5NtIrew+LF8jka/g6z3ENue3PW1HMT
	 QpIfFW6A0ZYPxub04WvoofC7gHarObp3jB4w/keO9yvNxZkbCv6aGOR8RI6AGtAvle
	 YUzz+uDvYCP+OvdEsnIYgYnQ0pl9F8ppwOrVnozFyFb9U23mKwMZVyxNEQou6CXahO
	 gZcurtP/h8+SQ==
Date: Sun, 29 Nov 2026 03:14:55 +0200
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
Subject: Re: [RFC PATCH v8 09/29] apparmor: Mediate MOVE_MOUNT_CLONE as
 recursive bind
Message-ID: <awt8jz8MO1e1m0WF@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-10-jarkko@kernel.org>
 <sashiko-outbox-239173@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239173@kernel.org>
X-Rspam-User:
X-Stat-Signature: a5xwry3gqy94m9or5fo9kddqhgt4fk4f
X-Rspamd-Queue-Id: D3B5020003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795914900-215358
X-HE-Meta: U2FsdGVkX1/JW/aODTUgu0+0g4zKekiRCggjOUkI3bKik7BMwJYG1ZHMvgxqGBNyNFSO3aPQkNjOXoK5/FUuZo33Z2ITsLaVtG/naeuNj6dzxiZnWMqQsXKwfl9TTuuCWg8G4KRm2Htu7eCfOETOFCbUFCA1jW9ShlemHxbIf1SDdF3Uu7DxD6xKWCEaslJKMG2M5Ic7jKyOzDt8bss/h6pi6e7+jbp6ybEgqjW7EuivVcDq6mAa23kYzWMHk6CpqvX1v2UjEGYzm/w5lk0V9hl3KObH9uLTw4uWD9Gx/mWt12z/f5hCj05t4g13rNwgVhc+Nm6kpuJi97LGcI43cy//TJjAxgcEtlr1hfH8MCGESK1QqcUuMpu2AS1/YYnok6h+LPei5WGEXSeJZTapzYcg+zdoAMy1hdBwho8dDbsD2iwVyd4bC1NcLzYviMvtFgNHp77lq9fdkp28BpZEQZw6fWdjonWOutFfeAuxE6lI+CkQngzRujCPI0qDv80rtAMkblMGyNI908bkuxJQzXEB/ZoB4NlUt3Ukd2ksrqgPYDTI12jnUvK7T4AJj52CuXh28XN2BcJDvDkbAFCG4DYTUy4sql/EYdOusdLHA1QfzD65ZOwyVgRkvWNJe7jftbVbNoLh1de3yVgbc7MlEyM3SpDhFds6zQDCFMCAHYqWnkPxCneqISqP+puAXyxhp+8h7Al4DzgZBK0HsJM0Ff8MoFQUI8Fh54mvBTfjI4k+40q4R4+PVAfdwK6Hr328t+K9h7bHZeR6hNzFMAj97prSp9k6gEs3icFxl+UFsACJFRyYMJjr/MOs0ydSTlgAVz0pIDRild7gsSaIxFcBXQrba0Tyl6+RuWReEklsdzQoiPvXrlSmStBaqjTeV0CcTS5uAiZqGWdPbXdRI+sy0YcO6WZSlV2hrg87eQjPr4lDht3Uy1zvqqXTnNYyvYkxUjg/UxsYt4UK/xPmiNl
 pZrornfV
 wRem876ebri0l1iphmT7viTzrMZevOVIGg/+jbmiURGPV38R94qunIVDfzLCh2DNXgQUVeaJf79GoC1pFTmwXRYA6F6oJXmAOVNGIUAGq49VHbnIFhp0yEwwyzs1HKOVGkwbs4GJHW3Ht1020Rd+JK6uELaR2SJqXnMV4swFbJPSH7jAGF3AXOuQ7pI/rb4bt96mXKRF0HohmX/ghtm201SRqicpb1Vs5nX5NRrcdlnS9xUehlMvxVQ49gDs2ITDGFQbA+i4C3fs49uwiLYLZpvt+qLkpNMj7+5SmkAhYgd6T2zJmUCprRMHIuzD/2EG0Ogt5Q0rR66pl2ync/6FcuWFtceUSlBnY78/+cFU5Uq47/ZVnEdZvPBsXotA/DLgMKjoaiJeu/CoOaoJrdEO35tG6v3U6HRqEAoXqT+4YlK12BINcSZhYErbLW2UD0dcdmrjKrNVprInSTN0z3swvly3Fci1pE/QK+fgBf6F1XGPQTVKxldmlc/GbvgmIunuZxsDStZGc4ot0yDPDR23QeFKVDiVv50F3vW9THJ6NYiutnM5VYUI0SudrAq4Webzz4LOZP8Whi4MPygs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:11:08AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] apparmor: aa_move_mount() fails with -EACCES on foreign
>   target_mnt_ns to_path

I think this could be resolved with a new path flag:

diff --git a/security/apparmor/include/path.h b/security/apparmor/include/path.h
index 250812a77e11..22f420d54950 100644
--- a/security/apparmor/include/path.h
+++ b/security/apparmor/include/path.h
@@ -23,6 +23,7 @@ enum path_flags {

        PATH_DELEGATE_DELETED = 0x10000, /* delegate deleted files */
        PATH_MEDIATE_DELETED = 0x20000,  /* mediate deleted paths */
+       PATH_TARGET_MNTNS = 0x40000,     /* resolve path in target mntns */
 };

 int aa_path_name(const struct path *path, int flags, char *buffer,
diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
index 8d3db6bfdfb6..2dfe26e99fc1 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -231,6 +231,7 @@ static int path_flags(const struct aa_profile *profile, const struct path *path)
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
  * @devinfo: error str if (IS_ERR(@devname))
+ * @pflags: extra path lookup flags for @mntpath
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -239,7 +240,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
                              const struct path *mntpath, char *buffer,
                              const char *devname, const char *type,
                              unsigned long flags, void *data, bool binary,
-                             const char *devinfo,
+                             const char *devinfo, int pflags,
                              struct apparmor_audit_data *ad)
 {
        struct aa_perms perms = { };
@@ -256,8 +257,8 @@ static int match_mnt_path_str(struct aa_profile *profile,

        ad->mnt.type = type;

-       error = aa_path_name(mntpath, path_flags(profile, mntpath), buffer,
-                            &mntpnt, &ad->info, profile->disconnected);
+       error = aa_path_name(mntpath, path_flags(profile, mntpath) | pflags,
+                            buffer, &mntpnt, &ad->info, profile->disconnected);
        if (error)
                return aa_audit_perm_error(&profile->label, AA_MAY_MOUNT,
                                           error, ad, audit_cb);
@@ -294,6 +295,7 @@ static int match_mnt_path_str(struct aa_profile *profile,
  * @flags: mount flags to match
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
+ * @pflags: extra path lookup flags for @path
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -301,7 +303,8 @@ static int match_mnt_path_str(struct aa_profile *profile,
 static int match_mnt(struct aa_profile *profile, const struct path *path,
                     char *buffer, const struct path *devpath, char *devbuffer,
                     const char *type, unsigned long flags, void *data,
-                    bool binary, struct apparmor_audit_data *ad)
+                    bool binary, int pflags,
+                    struct apparmor_audit_data *ad)
 {
        const char *devname = NULL, *info = NULL;
        struct aa_ruleset *rules = profile->label.rules[0];
@@ -322,7 +325,8 @@ static int match_mnt(struct aa_profile *profile, const struct path *path,
        }

        return match_mnt_path_str(profile, path, buffer, devname,
-                                 type, flags, data, binary, info, ad);
+                                 type, flags, data, binary, info,
+                                 pflags, ad);
 }

 int aa_remount(const struct cred *subj_cred,
@@ -346,7 +350,7 @@ int aa_remount(const struct cred *subj_cred,
                return -ENOMEM;
        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, NULL, NULL, NULL,
-                                 flags, data, binary, &ad));
+                                 flags, data, binary, 0, &ad));
        aa_put_buffer(buffer);

        return error;
@@ -384,7 +388,8 @@ int aa_bind_mount(const struct cred *subj_cred,

        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, &old_path,
-                                 old_buffer, NULL, flags, NULL, false, &ad));
+                                 old_buffer, NULL, flags, NULL, false, 0,
+                                 &ad));
 out:
        aa_put_buffer(buffer);
        aa_put_buffer(old_buffer);
@@ -415,7 +420,7 @@ int aa_mount_change_type(const struct cred *subj_cred,
                return -ENOMEM;
        error = fn_for_each(label, profile,
                        match_mnt(profile, path, buffer, NULL, NULL, NULL,
-                                 flags, NULL, false, &ad));
+                                 flags, NULL, false, 0, &ad));
        aa_put_buffer(buffer);

        return error;
@@ -429,6 +434,7 @@ int aa_move_mount(const struct cred *subj_cred,
        char *to_buffer = NULL, *from_buffer = NULL;
        unsigned long mnt_flags = (flags & MOVE_MOUNT_CLONE) ?
                                  (MS_BIND | MS_REC) : MS_MOVE;
+       int pflags = 0;
        int error;
        DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
        ad.mnt.flags = mnt_flags;
@@ -437,19 +443,25 @@ int aa_move_mount(const struct cred *subj_cred,
        AA_BUG(!from_path);
        AA_BUG(!to_path);

+       if (!our_mnt(from_path->mnt)) {
+               if (flags & MOVE_MOUNT_CLONE)
+                       return -EINVAL;
+               /* moving a mount detached from the namespace */
+               from_path = NULL;
+       }
+
        to_buffer = aa_get_buffer(false);
        from_buffer = aa_get_buffer(false);
        error = -ENOMEM;
        if (!to_buffer || !from_buffer)
                goto out;

-       if (!(flags & MOVE_MOUNT_CLONE) && !our_mnt(from_path->mnt))
-               /* moving a mount detached from the namespace */
-               from_path = NULL;
+       if ((flags & MOVE_MOUNT_T_MNTNS) && !our_mnt(to_path->mnt))
+               pflags = PATH_TARGET_MNTNS;
        error = fn_for_each(label, profile,
                        match_mnt(profile, to_path, to_buffer, from_path,
                                  from_buffer, NULL, mnt_flags, NULL, false,
-                                 &ad));
+                                 pflags, &ad));
 out:
        aa_put_buffer(to_buffer);
        aa_put_buffer(from_buffer);
@@ -526,12 +538,12 @@ int aa_new_mount(const struct cred *subj_cred, struct aa_label *label,
                error = fn_for_each(label, profile,
                                match_mnt(profile, path, buffer, dev_path,
                                          dev_buffer, type, flags, data,
-                                         binary, &ad));
+                                         binary, 0, &ad));
        } else {
                error = fn_for_each(label, profile,
                                match_mnt_path_str(profile, path, buffer,
                                                   dev_name, type, flags, data,
-                                                  binary, NULL, &ad));
+                                                  binary, NULL, 0, &ad));
        }

 out:
diff --git a/security/apparmor/path.c b/security/apparmor/path.c
index 2494e8101538..3443f5a86871 100644
--- a/security/apparmor/path.c
+++ b/security/apparmor/path.c
@@ -116,14 +116,14 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
        }

        /* resolve paths relative to chroot?*/
-       if (flags & PATH_CHROOT_REL) {
+       if ((flags & PATH_CHROOT_REL) && !(flags & PATH_TARGET_MNTNS)) {
                struct path root;
                get_fs_root(current->fs, &root);
                res = __d_path(path, &root, buf, buflen);
                path_put(&root);
        } else {
                res = d_absolute_path(path, buf, buflen);
-               if (!our_mnt(path->mnt))
+               if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
                        connected = 0;
        }

@@ -143,7 +143,7 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
                        *name = buf;
                        goto out;
                }
-       } else if (!our_mnt(path->mnt))
+       } else if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
                connected = 0;

        *name = res;
diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 24fbce2e4322..0965e2f65509 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -1244,12 +1244,14 @@ static struct aa_profile *unpack_profile(struct aa_ext *e, char **ns_name)
                goto fail;

        /* path_flags is optional */
-       if (aa_unpack_u32(e, &profile->path_flags, "path_flags"))
+       if (aa_unpack_u32(e, &profile->path_flags, "path_flags")) {
+               profile->path_flags &= ~PATH_TARGET_MNTNS;
                profile->path_flags |= profile->label.flags &
                        PATH_MEDIATE_DELETED;
-       else
+       } else {
                /* set a default value if path_flags field is not present */
                profile->path_flags = PATH_MEDIATE_DELETED;
+       }

        info = "failed to unpack profile capabilities";
        if (!aa_unpack_cap_low(e, &rules->caps.allow, NULL))

Br, Jarkko

