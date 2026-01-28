# telegram-mcp Tool Reference

Detailed documentation for all tools provided by the telegram-mcp server.

## Chat & Group Management

- **get_chats(page=1, page_size=20)**: Get a paginated list of chats.
- **list_chats(chat_type=None, limit=100)**: List chats with metadata and filtering.
- **get_chat(chat_id)**: Detailed info about a specific chat.
- **create_group(title, user_ids)**: Create a new group with specified users.
- **invite_to_group(group_id, user_ids)**: Invite users to a group or channel.
- **create_channel(title, about="", megagroup=False)**: Create a channel or supergroup.
- **edit_chat_title(chat_id, title)**: Change chat/group/channel title.
- **delete_chat_photo(chat_id)**: Remove chat/group/channel photo.
- **leave_chat(chat_id)**: Leave a group or channel.
- **get_participants(chat_id)**: List all participants in a chat.
- **get_admins(chat_id)**: List all admins in a chat.
- **get_banned_users(chat_id)**: List all banned users in a chat.
- **promote_admin(chat_id, user_id)**: Promote user to admin.
- **demote_admin(chat_id, user_id)**: Demote admin to user.
- **ban_user(chat_id, user_id)**: Ban user from chat.
- **unban_user(chat_id, user_id)**: Unban user from chat.
- **get_invite_link(chat_id)**: Get/export the invite link for a group or channel.
- **export_chat_invite(chat_id)**: Export a new invite link.
- **import_chat_invite(hash)**: Join chat by invite hash.
- **join_chat_by_link(link)**: Join chat by invite link (e.g., https://t.me/+...).
- **subscribe_public_channel(channel)**: Subscribe to a public channel or supergroup by username or ID.

## Messaging

- **get_messages(chat_id, page=1, page_size=20)**: Paginated messages from a chat.
- **list_messages(chat_id, limit=50, search_query=None, from_date=None, to_date=None)**: Filtered messages.
- **list_topics(chat_id, limit=20, offset_topic=None, search_query=None)**: List forum topics in supergroups.
- **send_message(chat_id, message)**: Send a text message.
- **reply_to_message(chat_id, message_id, text)**: Reply to a specific message.
- **edit_message(chat_id, message_id, new_text)**: Edit your own message.
- **delete_message(chat_id, message_id)**: Delete a message.
- **forward_message(from_chat_id, message_id, to_chat_id)**: Forward a message.
- **pin_message(chat_id, message_id)**: Pin a message.
- **unpin_message(chat_id, message_id)**: Unpin a message.
- **mark_as_read(chat_id)**: Mark all messages in a chat as read.
- **get_message_context(chat_id, message_id, context_size=5)**: Get context around a message.
- **get_history(chat_id, limit=100)**: Full chat history (up to limit).
- **get_pinned_messages(chat_id)**: List all pinned messages in a chat.
- **get_last_interaction(contact_id)**: Most recent message with a contact.
- **create_poll(chat_id, question, options, multiple_choice=False, quiz_mode=False, public_votes=True, close_date=None)**: Create a poll.
- **list_inline_buttons(chat_id, message_id=None, limit=20)**: Inspect inline keyboards.
- **press_inline_button(chat_id, message_id=None, button_text=None, button_index=None)**: Trigger inline button callbacks.
- **send_reaction(chat_id, message_id, emoji, big=False)**: Add a reaction to a message.
- **remove_reaction(chat_id, message_id)**: Remove a reaction from a message.
- **get_message_reactions(chat_id, message_id, limit=50)**: Get all reactions on a message.

## Contact Management

- **list_contacts()**: List all contacts.
- **search_contacts(query)**: Search contacts by name/phone/username.
- **add_contact(phone, first_name, last_name="")**: Add a contact.
- **delete_contact(user_id)**: Delete a contact.
- **block_user(user_id)**: Block a user.
- **unblock_user(user_id)**: Unblock a user.
- **import_contacts(contacts)**: Bulk import contacts.
- **export_contacts()**: Export all contacts as JSON.
- **get_blocked_users()**: List blocked users.
- **get_contact_ids()**: List all contact IDs.
- **get_direct_chat_by_contact(contact_query)**: Find direct chat with a contact by name/username/phone.
- **get_contact_chats(contact_id)**: List all chats with a contact.

## User & Profile

- **get_me()**: Get your own user info.
- **update_profile(first_name=None, last_name=None, about=None)**: Update your profile.
- **delete_profile_photo()**: Remove your profile photo.
- **get_user_photos(user_id, limit=10)**: Get a user's profile photos.
- **get_user_status(user_id)**: Get a user's online status.

## Search & Discovery

- **search_public_chats(query)**: Search public chats/channels/bots.
- **search_messages(chat_id, query, limit=50)**: Search messages in a specific chat.
- **resolve_username(username)**: Resolve a username to an ID.

## Stickers, GIFs, Bots

- **get_sticker_sets()**: List your sticker sets.
- **get_bot_info(bot_username)**: Get info about a bot.
- **set_bot_commands(bot_username, commands)**: Set bot commands (for bot accounts).

## Privacy, Settings, and Misc

- **get_privacy_settings()**: Get privacy settings.
- **set_privacy_settings(key, allow_users=None, disallow_users=None)**: Set privacy settings.
- **mute_chat(chat_id)**: Mute notifications for a chat.
- **unmute_chat(chat_id)**: Unmute notifications.
- **archive_chat(chat_id)**: Archive a chat.
- **unarchive_chat(chat_id)**: Unarchive a chat.
- **get_recent_actions(chat_id)**: Get recent admin actions.

## Drafts

- **save_draft(chat_id, message, reply_to_msg_id=None, no_webpage=False)**: Save a draft.
- **get_drafts()**: Get all draft messages.
- **clear_draft(chat_id)**: Clear a draft from a specific chat.
